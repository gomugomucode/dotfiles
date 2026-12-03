# ==========================================
# 12. Extra Linux File & Text Utilities
# ==========================================

# Linux 'cat' (read file contents cleanly)
if (Get-Alias cat -ErrorAction SilentlyContinue) { Remove-Item alias:cat }
Set-Alias cat Get-Content

# Linux 'head' and 'tail' (view top or bottom lines of a file)
function head {
    param([string]$Path, [int]$n = 10)
    Get-Content $Path -TotalCount $n
}

function tail {
    param([string]$Path, [int]$n = 10, [switch]$f)
    if ($f) {
        Get-Content $Path -Tail $n -Wait
    } else {
        Get-Content $Path -Tail $n
    }
}

# Linux 'which' (find exact path of an executable/command)
function which {
    param([string]$Command)
    (Get-Command $Command -ErrorAction SilentlyContinue).Source
}

# Linux 'wc -l' (count lines in a file or piped output)
function wc {
    param([string]$Flag, [string]$Path)
    if ($Path) {
        (Get-Content $Path | Measure-Object -Line).Lines
    } else {
        ($Input | Measure-Object -Line).Lines
    }
}

# Linux 'mkdir -p' (create nested folders without errors)
function mkdir_linux {
    param([Parameter(ValueFromRemainingArguments=$true)]$ArgsList)
    $Cleaned = $ArgsList | Where-Object { $_ -ne '-p' }
    New-Item -ItemType Directory -Path $Cleaned -Force | Out-Null
}
if (Get-Alias mkdir -ErrorAction SilentlyContinue) { Remove-Item alias:mkdir }
Set-Alias mkdir mkdir_linux

# ==========================================
# 13. Kali / Pentesting CLI Shortcuts
# ==========================================

# Linux 'ifconfig' (view clean network interfaces & IPs)
function ifconfig {
    Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, DNSServer
}

# Linux 'netstat -tulnp' equivalent (see all active listening ports)
function ports {
    Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort
}

# Check public IP address from the terminal (great for VPN/proxy checks)
function pubip {
    (Invoke-RestMethod -Uri "https://ipify.org").ip
}

# Instant shortcut to jump straight into Kali WSL
function kali {
    wsl -d kali-linux
}
