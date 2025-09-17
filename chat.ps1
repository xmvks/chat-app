param(
    [string]$server = "127.0.0.1",
    [int]$port = 5000
)

$client = New-Object System.Net.Sockets.TcpClient($server, $port)
$stream = $client.GetStream()
$reader = New-Object System.IO.StreamReader($stream)
$writer = New-Object System.IO.StreamWriter($stream)
$writer.AutoFlush = $true

Write-Host "Połączono z $server:$port"
Write-Host "Wpisz wiadomość (CTRL+C aby zakończyć)."

# Odbieranie wiadomości w tle
Start-Job {
    param($reader)
    while ($true) {
        try {
            $line = $reader.ReadLine()
            if ($line) { Write-Host "`n$line" -ForegroundColor Cyan }
        } catch { break }
    }
} -ArgumentList $reader | Out-Null

# Wysyłanie wiadomości
while ($true) {
    $msg = Read-Host
    if ($msg -eq "exit") { break }
    $writer.WriteLine($msg)
}
