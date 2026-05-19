

#
# GOAL: NO AI USAGE
# REWRITE myfetch.ps1 from scratch
# GOAL 1: Optimize to make faster


Add-Type -AssemblyName System.Drawing

# Take in an Image
$image_path = (Get-ChildItem -Path "C:\Scripts\ASCII_Photos\" | Get-Random).FullName
$image = [System.Drawing.Image]::FromFile($image_path)

# Set the width and height of image
$max_width = 50
$aspect_ratio = $image.Height / $image.Width #maintain width, swap if you have set height and want new width
$width = $max_width
$height = [math]::Round($width * $aspect_ratio * 0.5) #halves the heights because terminal characters can be taller

# Create a bitmap
$bitmap = New-Object System.Drawing.Bitmap($width, $height)
# Graphics object to actually draw bitmap, i guess
$graphics = [System.Drawing.Graphics]::FromImage($bitmap) 
$graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$graphics.DrawImage($image, 0, 0, $width, $height)

# Qol Variables for getting the system information


# Character for ASCII
$density = "@B%8&WM#*oahkbdpqwmZO0QLCJUYXzcvunxrjft/\|()1{}[]?-_+~<>i!lI;:'^,..."

$ascii_arr = New-Object System.Collections.Generic.List[string]

for ($y = 0; $y -lt $bitmap.Height; $y++) {

    $row = New-Object System.Text.StringBuilder
    for ($x = 0; $x -lt $bitmap.Width; $x++) {
        
        #Get color, brightness, index, and char
        $color = $bitmap.GetPixel($x, $y)
        $brightness = ($color.R * 0.299 + $color.G * 0.587 + $color.B * 0.114) #using weight instead of /3 because idk, why not
        $index = [math]::Floor(($brightness / 256) * ($density.length - 1))
        $char = $density[$index]

        if ($color.A -lt 128) {
            [void]$row.Append(" ")
        } else {
            [void]$row.Append($PSStyle.Foreground.FromRgb($color.R, $color.G, $color.B))
            [void]$row.Append($char)
            [void]$row.Append($PSStyle.Reset)
        }
    }
    $ascii_arr.Add($row.ToString())
}

$colored_box = 
        "$($PSStyle.Background.FromRgb(0,0,0))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(196,0,0))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(0,196,0))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(196,126,0))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(0,0,196))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(196,0,196))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(0,196,196))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(196,196,196))  $($PSStyle.Reset)"

$colored_box2 =
        "$($PSStyle.Background.FromRgb(78,78,78))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(220,78,78))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(78,220,78))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(243,243,78))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(78,78,220))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(243,78,243))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(78,243,243))  $($PSStyle.Reset)" +
        "$($PSStyle.Background.FromRgb(255,255,255))  $($PSStyle.Reset)"

# Static System Information, most of it will be written text when fetching is too slow and redundant
$info_lines = @(
    "$($PSStyle.Foreground.FromRgb(0,196,0))cltwi@CLIFORDWPC$($PSStyle.Rest)",
    "---------------------------",
    "$($PSStyle.Foreground.FromRgb(0,196,0))OS:$($PSStyle.Reset) Microsoft Windows 11 Home ARM 64-bit Processor",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Sys Type:$($PSStyle.Reset) ARM64-based PC"
    "$($PSStyle.Foreground.FromRgb(0,196,0))Build:$($PSStyle.Reset) 26200",
    "$($PSStyle.Foreground.FromRgb(0,196,0))CPU:$($PSStyle.Reset) Snapdragon(R) X 10-core X1P64100 @ 3.40 GHz",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Cores:$($PSStyle.Reset) 10 Cores / 10 Threads",
    "$($PSStyle.Foreground.FromRgb(0,196,0))GPU:$($PSStyle.Reset) Qualcomm(R) Adreno(TM) X1-85 GPU",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Display:$($PSStyle.Reset) 2304x1536",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Monitor:$($PSStyle.Reset) Surface Panel Driver V",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Board:$($PSStyle.Reset) Microsoft Corporation Microsoft Surface Laptop, 7th Edition",
    "$($PSStyle.Foreground.FromRgb(0,196,0))BIOS:$($PSStyle.Reset) $((Get-CimInstance Win32_BIOS).SMBIOSBIOSVersion)",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Shell:$($PSStyle.Reset) PowerShell $($PSVersionTable.PSVersion)",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Terminal:$($PSStyle.Reset) Windows Terminal",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Network:$($PSStyle.Reset) Qualcomm(R) FastConnect(TM) 7800 Mobile Connectivity System",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Sound:$($PSStyle.Reset) Qualcomm(R) Aqstic(TM) Audio Adapter Device",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Languages:$($PSStyle.Reset) {en-US, ja-JP}"
    "$($PSStyle.Foreground.FromRgb(0,196,0))Battery:$($PSStyle.Reset) $((Get-CimInstance Win32_Battery).EstimatedChargeRemaining)%",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Locale:$($PSStyle.Reset) 0409",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Timezone:$($PSStyle.Reset) (UTC-05:00) Indiana (East)",
    "$($PSStyle.Foreground.FromRgb(0,196,0))Time:$($PSStyle.Reset) $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
    "",
    "$($colored_box)"
    "$($colored_box2)"
)

$total_line = [math]::Max($ascii_arr.Count, $info_lines.Count)
for ($i = 0; $i -lt $total_line; $i++) {
    $left = if ($i -lt $ascii_arr.Count) { $ascii_arr[$i] } else { " " * $max_width}
    $right = if ($i -lt $info_lines.Count) { $info_lines[$i] } else { "" }
    [System.Console]::WriteLine("$left      $right")
}

$image.Dispose()
$bitmap.Dispose()
$graphics.Dispose()


##########################
# REFLECTION:
# Used a bit of AI, mainly for nit picky stuff like correcting syntax and help with minor ideations
# like figuring out how to put the colored boxes together.
#
# Most of it made sense; the graphics part didn't but I don't see myself using powershell long-term.
# I was able to reproduce a lot from memory, with some reference, but I understand the steps.
#
# I was able to make it faster mainly by reducing the amount of fetches it was making to system information alongside calculation by replacing with text
# most of the output was static, so it made sense to keep it text anyway.
#
# Overall, happy with this small project, even with my use of AI.
# I will atleast know how to reproduce in another language, maybe. But I know the steps well.
##########################
