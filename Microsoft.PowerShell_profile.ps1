# PowerShell 7 Profile

$startTime = Get-Date

# Alias for omniroute
Set-Alias -Name ore -Value omniroute

# PSReadLine: bash/fish-like
Import-Module PSReadLine # управление вводом в консоли

Set-PSReadLineOption -EditMode Emacs                     # Ctrl+A/E/W/U как в bash
Set-PSReadLineOption -PredictionSource HistoryAndPlugin  # fish-подобные подсказки
Set-PSReadLineOption -PredictionViewStyle ListView       # список вариантов снизу
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -MaximumHistoryCount 10000
Set-PSReadLineOption -BellStyle None # отключает звуковой сигнал

# Поиск по истории стрелками (как zsh history-substring-search)
Set-PSReadLineKeyHandler -Key UpArrow   -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
Set-PSReadLineKeyHandler -Key Tab       -Function MenuComplete
Set-PSReadLineKeyHandler -Key Ctrl+d    -Function DeleteCharOrExit
Set-PSReadLineKeyHandler -Key Ctrl+RightArrow -Function ForwardWord
Set-PSReadLineKeyHandler -Key Ctrl+LeftArrow  -Function BackwardWord

# Подсветка
Set-PSReadLineOption -Colors @{
  Command   = 'Cyan'
  Parameter = 'Gray'
  String    = 'Green'
  Variable  = 'Yellow'
  Comment   = 'DarkGray'
  Error     = 'Red'
  InlinePrediction = 'DarkGray'
}

# Alias
Set-Alias open Invoke-Item

# shortcuts
function ..  { Set-Location .. }
function ~   { Set-Location $HOME }
function pkill($name) { Get-Process $name -EA 0 | Stop-Process -Force }
function envs { Get-ChildItem Env: }
function django { uv run python manage.py $args }

# git shortcuts
function gss { git status $args }
function ga  { git add $args }
function gct { git commit -m $args }
function gph { git push $args }
function gpl { git pull $args }
function gco { git checkout $args }

# Prompt (минимал, ветка git)
function prompt {
  $p = (Get-Location).Path.Replace($HOME,'~')
  $branch = ''
  if (Test-Path .git) {
    $b = git rev-parse --abbrev-ref HEAD 2>$null
    if ($b) { $branch = " `e[33m($b)`e[0m" }
  }
  "`e[36m$p`e[0m$branch `e[32m❯`e[0m "
}

# UTF-8
$OutputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()

# Install-Module PSFzf -Scope CurrentUser # winget install junegunn.fzf

# Loaded time
Write-Host "Loaded: $([math]::Round(((Get-Date) - $startTime).TotalSeconds, 2))s" -ForegroundColor DarkGray
