fastfetch

Invoke-Expression (&starship init powershell)

function cmatrix {
    $esc    = [char]27
    $fgMain = "$esc[38;2;194;194;244m"
    $fgHead = "$esc[38;2;242;242;253m"
    $fgDim  = "$esc[38;2;110;107;143m"
    $chars  = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ@#$%&*+-=<>?"
    $rand   = [System.Random]::new()

    [Console]::CursorVisible = $false
    Clear-Host
    try {
        $w = [Console]::WindowWidth
        $h = [Console]::WindowHeight
        $drops = for ($i = 0; $i -lt $w; $i++) { $rand.Next(-$h, 0) }

        while ($true) {
            if ([Console]::KeyAvailable) {
                $key = [Console]::ReadKey($true)
                if ($key.Key -eq 'Q' -or $key.Key -eq 'Escape' -or ($key.Modifiers -band [ConsoleModifiers]::Control -and $key.Key -eq 'C')) { break }
            }
            if ([Console]::WindowWidth -ne $w -or [Console]::WindowHeight -ne $h) {
                $w = [Console]::WindowWidth; $h = [Console]::WindowHeight
                $drops = for ($i = 0; $i -lt $w; $i++) { $rand.Next(-$h, 0) }
                Clear-Host
            }
            $sb = [System.Text.StringBuilder]::new()
            for ($x = 0; $x -lt $w; $x += 2) {
                $y = $drops[$x]
                if ($y -ge 0 -and $y -lt $h) {
                    $c = $chars[$rand.Next($chars.Length)]
                    [void]$sb.Append("$esc[$($y+1);$($x+1)H$fgHead$c")
                }
                if ($y - 1 -ge 0 -and $y - 1 -lt $h) {
                    $c = $chars[$rand.Next($chars.Length)]
                    [void]$sb.Append("$esc[$y;$($x+1)H$fgMain$c")
                }
                if ($y - 5 -ge 0 -and $y - 5 -lt $h) {
                    $c = $chars[$rand.Next($chars.Length)]
                    [void]$sb.Append("$esc[$($y-4);$($x+1)H$fgDim$c")
                }
                $tail = $y - $rand.Next(10, 22)
                if ($tail -ge 0 -and $tail -lt $h) {
                    [void]$sb.Append("$esc[$($tail+1);$($x+1)H ")
                }
                $drops[$x]++
                if ($drops[$x] - $h -gt 22) { $drops[$x] = $rand.Next(-15, 0) }
            }
            [Console]::Write($sb.ToString())
            Start-Sleep -Milliseconds 45
        }
    } finally {
        [Console]::Write("$esc[0m")
        [Console]::CursorVisible = $true
        Clear-Host
    }
}
