param(
    [string]$SourceRoot = ".\source\elon",
    [string]$PlatformsRoot = ".\platforms"
)

$ErrorActionPreference = "Stop"

function Get-SkillParts {
    param([string]$Path)

    $content = Get-Content -Raw -Encoding UTF8 $Path
    if ($content -notmatch "(?s)^---\s*\r?\n(?<fm>.*?)\r?\n---\s*\r?\n(?<body>.*)$") {
        throw "Missing frontmatter: $Path"
    }

    $frontmatter = $Matches.fm
    $body = $Matches.body.TrimStart()
    $name = [regex]::Match($frontmatter, "(?m)^name:\s*(?<v>.+?)\s*$").Groups["v"].Value.Trim()
    if (-not $name) {
        $name = [IO.Path]::GetFileNameWithoutExtension($Path)
    }
    $description = [regex]::Match($frontmatter, "(?m)^description:\s*(?<v>.+?)\s*$").Groups["v"].Value.Trim()

    [pscustomobject]@{
        Name = $name
        Description = $description
        Body = $body
        Raw = $content
    }
}

function Convert-ToDisplayName {
    param([string]$Name)
    (($Name -split "-") | ForEach-Object {
        if ($_ -eq "qa") { "QA" }
        elseif ($_ -eq "ux") { "UX" }
        else { (Get-Culture).TextInfo.ToTitleCase($_) }
    }) -join " "
}

function Escape-TomlString {
    param([string]$Value)
    return ($Value -replace "\\", "\\" -replace '"', '\"')
}

function Escape-TomlMultiline {
    param([string]$Value)
    return ($Value -replace '"""', '\"\"\"')
}

function Insert-AfterFirstHeading {
    param(
        [string]$Body,
        [string]$Insert
    )

    $lines = $Body -split "`r?`n"
    $result = [System.Collections.Generic.List[string]]::new()
    $inserted = $false

    foreach ($line in $lines) {
        $result.Add($line)
        if (-not $inserted -and $line.StartsWith("# ")) {
            $result.Add("")
            foreach ($insertLine in ($Insert -split "`r?`n")) {
                $result.Add($insertLine)
            }
            $inserted = $true
        }
    }

    if (-not $inserted) {
        foreach ($insertLine in ($Insert -split "`r?`n")) {
            $result.Insert(0, $insertLine)
        }
    }

    return ($result -join "`r`n")
}

$codexRoot = Join-Path $PlatformsRoot "codex\skills\Elon"
$claudeRoot = Join-Path $PlatformsRoot "claude\.claude\skills"
$geminiCommandRoot = Join-Path $PlatformsRoot "gemini\.gemini\commands\elon"
$geminiGemRoot = Join-Path $PlatformsRoot "gemini\gems"
$grokRoot = Join-Path $PlatformsRoot "grok\workspaces"

New-Item -ItemType Directory -Force -Path $codexRoot, $claudeRoot, $geminiCommandRoot, $geminiGemRoot, $grokRoot | Out-Null

$skills = Get-ChildItem $SourceRoot -Filter "*.md" | Sort-Object Name | ForEach-Object {
    Get-SkillParts $_.FullName
}

foreach ($skill in $skills) {
    $id = $skill.Name

    $codexDir = Join-Path $codexRoot $id
    New-Item -ItemType Directory -Force -Path $codexDir | Out-Null
    Set-Content -LiteralPath (Join-Path $codexDir "SKILL.md") -Value $skill.Raw -Encoding UTF8

    $codexAgentsDir = Join-Path $codexDir "agents"
    $codexMetadata = Join-Path $codexAgentsDir "openai.yaml"
    if (-not (Test-Path $codexMetadata)) {
        New-Item -ItemType Directory -Force -Path $codexAgentsDir | Out-Null
        $displayName = Convert-ToDisplayName $id
        $openaiYaml = @"
interface:
  display_name: "$displayName"
  short_description: "Elon OS $displayName skill"
  default_prompt: "Use `$$id to apply this Elon Musk OS skill."
"@
        Set-Content -LiteralPath $codexMetadata -Value $openaiYaml -Encoding UTF8
    }

    $claudeDir = Join-Path $claudeRoot $id
    New-Item -ItemType Directory -Force -Path $claudeDir | Out-Null
    $claudeNote = @"
## Claude Code Notes
- Install this folder at ``~/.claude/skills/$id/`` for personal use or ``.claude/skills/$id/`` for project use.
- Invoke directly with ``/$id`` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.
"@
    $claudeBody = Insert-AfterFirstHeading $skill.Body $claudeNote
    $claudeContent = "---`r`nname: $id`r`ndescription: $($skill.Description)`r`n---`r`n`r`n$claudeBody`r`n"
    Set-Content -LiteralPath (Join-Path $claudeDir "SKILL.md") -Value $claudeContent -Encoding UTF8

    $geminiPrompt = @"
You are Gemini CLI applying the Elon Musk OS skill ``$id``.

Gemini-specific operating rules:
- Treat this TOML custom command as explicit invocation of the skill.
- Use project files and tools when they are relevant, but keep the response grounded in the user's request.
- If current facts, product behavior, prices, laws, schedules, or platform rules matter, verify them instead of guessing.
- Keep ``GEMINI.md`` as the lightweight router and this command as the loaded specialty context.
- Ask before destructive filesystem, repository, deployment, or account changes.

Skill instructions:

$($skill.Body)
"@
    $geminiToml = "description = ""$(Escape-TomlString "Use the Elon Musk OS $id skill in Gemini CLI.")""`r`nprompt = """"""`r`n$(Escape-TomlMultiline $geminiPrompt)`r`n""""""`r`n"
    Set-Content -LiteralPath (Join-Path $geminiCommandRoot "$id.toml") -Value $geminiToml -Encoding UTF8

    $gem = @"
# Gemini Gem: Elon OS $id

Use this as the instruction text for a custom Gemini Gem. Optionally upload the canonical source file ``source/elon/$id.md`` as Gem knowledge.

## Gemini Gem Instructions

Apply the Elon Musk OS ``$id`` skill. Be direct, evidence-seeking, and pragmatic. Do not imitate Elon Musk's personality; extract the useful operating principles.

Gemini-specific behavior:
- Use uploaded Gem knowledge as the primary source when available.
- Use Deep Research or web-connected features only when the user needs current information or explicitly asks for research.
- Separate what comes from the skill instructions, what comes from user-provided files, and what is your inference.
- Prefer concise structured output over long explanation unless the user asks for depth.

## Skill Instructions

$($skill.Body)
"@
    Set-Content -LiteralPath (Join-Path $geminiGemRoot "$id.md") -Value $gem -Encoding UTF8

    $grok = @"
# Grok Workspace Skill: Elon OS $id

Use this file as Grok workspace custom instructions or upload it as a workspace knowledge document.

## Grok-Specific Instructions

Apply the Elon Musk OS ``$id`` skill. Be concise, candid, and reality-grounded, but do not imitate Elon Musk's personality, politics, or posting style.

- Treat workspace files and user-provided context as the primary source.
- Use live search, DeepSearch, or connected sources only when the user asks for current information or when facts are likely to have changed.
- Label live/current claims separately from first-principles reasoning.
- Prefer falsifiable tests, deletion, simplification, cost-floor thinking, and visible next actions.
- If a request is risky, illegal, unsafe, or trust-damaging, slow down and explain the constraint plainly.

## Skill Instructions

$($skill.Body)
"@
    Set-Content -LiteralPath (Join-Path $grokRoot "$id.md") -Value $grok -Encoding UTF8
}

$commandList = $skills | ForEach-Object { "- ``/elon:$($_.Name)``" }
$geminiIndex = @"
# Elon Musk OS for Gemini CLI

This file is intentionally lightweight because Gemini CLI loads ``GEMINI.md`` into every prompt.

Use the custom commands in ``.gemini/commands/elon/``:

$($commandList -join "`r`n")

Gemini-specific rules:
- Use ``/memory refresh`` after changing these files.
- Invoke one command per task unless the work is clearly multi-disciplinary.
- Keep current-fact research separate from the skill's first-principles reasoning.
"@
Set-Content -LiteralPath (Join-Path $PlatformsRoot "gemini\.gemini\GEMINI.md") -Value $geminiIndex -Encoding UTF8

$claudeIndex = @"
# Elon Musk OS for Claude Code

This project exports native Claude Code skills under ``.claude/skills/<skill-name>/SKILL.md``.

Claude Code can invoke skills automatically from their ``description``, or directly with ``/<skill-name>``.

Install locations:
- Personal: ``~/.claude/skills/<skill-name>/SKILL.md``
- Project: ``.claude/skills/<skill-name>/SKILL.md``
"@
Set-Content -LiteralPath (Join-Path $PlatformsRoot "claude\CLAUDE.md") -Value $claudeIndex -Encoding UTF8

$grokIndex = @"
# Elon Musk OS for Grok

xAI's public Grok documentation exposes workspaces, not a native local ``SKILL.md`` filesystem format. This folder provides workspace-ready instruction files.

Use one workspace file per role, or combine selected files into a larger workspace instruction set.

Recommended setup:
- Create a Grok workspace for the workstream.
- Paste one ``workspaces/<skill>.md`` file into custom instructions, or upload it as a workspace knowledge file.
- Add project docs as workspace knowledge when the skill needs local context.
"@
Set-Content -LiteralPath (Join-Path $PlatformsRoot "grok\README.md") -Value $grokIndex -Encoding UTF8

Write-Host "Exported $($skills.Count) skills to Codex, Claude, Gemini, and Grok platform folders."
