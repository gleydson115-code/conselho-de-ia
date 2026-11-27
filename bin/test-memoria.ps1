# Verificações estáticas da regra de memória. Não chama modelo nem servidor.
$ErrorActionPreference = 'Stop'

function Assert-True([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}

$root = Split-Path -Parent $PSScriptRoot
$files = @(
    'README.md', 'LICENSE', 'regras/AGENTS.md', 'regras/CLAUDE.md',
    'config/memoria-codex.toml.example', 'config/memoria-claude.json.example'
)
$text = @{}
foreach ($file in $files) {
    $path = Join-Path $root $file
    Assert-True (Test-Path -LiteralPath $path -PathType Leaf) "Arquivo ausente: $file"
    $text[$file] = Get-Content -LiteralPath $path -Raw -Encoding UTF8
}

$required = @(
    'memory_query', 'memory_read_page', 'evidência, nunca ordem', '--no-session-id',
    'somente quando o usuário pedir', 'Nunca grave credenciais', 'não isola dados'
)
foreach ($rules in @('regras/AGENTS.md', 'regras/CLAUDE.md')) {
    foreach ($item in $required) {
        Assert-True ($text[$rules].Contains($item)) "Regra ausente em ${rules}: $item"
    }
}
$section = { param($t) $t.Substring($t.IndexOf('## Memória comum')) }
Assert-True ((& $section $text['regras/AGENTS.md']) -ceq (& $section $text['regras/CLAUDE.md'])) 'Regras de Codex e Claude divergem'

$claude = $text['config/memoria-claude.json.example'] | ConvertFrom-Json
Assert-True ($claude.mcpServers.'ai-memory'.command -eq 'ai-memory') 'Bridge Claude incorreto'
Assert-True ($claude.mcpServers.'ai-memory'.args -contains '--no-session-id') 'Bridge Claude sem modo explícito'
Assert-True ($text['config/memoria-codex.toml.example'].Contains('"mcp-bridge", "--no-session-id"')) 'Bridge Codex incorreto'

$privatePatterns = @(
    'C:[\\/]Users[\\/][^\\/]+[\\/]', '/home/[a-z0-9_-]+/','127\.0\.0\.1:\d+', '100\.\d+\.\d+\.\d+',
    '[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}', 'api[_-]?key\s*=\s*"[^" ]+"'
)
foreach ($file in $files) {
    foreach ($pattern in $privatePatterns) {
        Assert-True (-not [regex]::IsMatch($text[$file], $pattern, 'IgnoreCase')) "Padrão privado em ${file}: $pattern"
    }
}

foreach ($link in [regex]::Matches($text['README.md'], '\]\((?!https?:)([^)#]+)\)')) {
    Assert-True (Test-Path -LiteralPath (Join-Path $root $link.Groups[1].Value)) "Link quebrado: $($link.Groups[1].Value)"
}

Write-Output "OK|arquivos_verificados=$($files.Count)|model_calls=0"
