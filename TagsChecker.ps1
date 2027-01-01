
cls
# ============================================================
# PHOTO TAG CHECKER
# Windows PowerShell 5.1 / PowerShell ISE
# ============================================================

# ============================================================
# 1. CONFIGURATION
# ============================================================

$PhotoRoot = "D:\OneDrive"

$HtmlUrl = "https://raw.githubusercontent.com/andrewbaylissphotography/web/refs/heads/main/index.html"

$GalleryMapping = @{

    "MegaconLive Birmingham - 2026 12 Dec" = "202612_megacon-birmingham"
    "MCM Comic Con London - 2026 10 Oct" = "202610_mcm_london"
    "Runefest 2026" = "202610_runefest2026"
    "Twitch Community Meetup - 2026.09.26 Cardiff" = "202609-twitchmeetup-cardiff"
    "Vtuber Expo - 2026 09 Sept" = "202609_vexpo"
    "MCM Comic Con Birmingham - 2026 08 Aug" = "202608-mcm-brum"
    "JapanExpo Paris" = "202607-japanexpoparis"
    "Oshi Vision 2026" = "20260614_oshivision"
    "MegaconLive Birmingham - 2026 03 Mar" = "202603_megacon-Birmingham"
    "Twitch Community Meetup - 2026.03 Birmingham" = "202603_twitchmeetup-dreamhack"
    "DreamHack - 2026" = "dreamhack2026"
    "MCM Comic Con Birmingham - 2025 11 Nov" = "202511-mcm-brum"
    "MCM Comic Con London - 2025 10 Oct" = "202510-mcm-london"
    "Film & Comic Con Cardiff - 2025 09 Sep" = "202509_cfcc"
    "Vtuber Expo - 2025 09 Aug" = "202509_vexpo"
    "Twitch Community Meetup - 2025.03 Cardiff" = "202503_twitchmeetupcardiff"
    "MCM Comic Con Birmingham - 2024 11 Nov" = "202411_mcmbrum"
    "MCM Comic Con London - 2024 10 Oct" = "202410_mcmldn"
    "Film & Comic Con Cardiff - 2024 10 Oct" = "202410_cfcc"
    "Vtuber Expo - 2024 08 Aug" = "202408_vexpo"
    "Gamescom - 2024 08 Aug" = "202408_gamescom"
    "UKCGF CARDIFF - 2024 06 Jun" = "20240609_ukcgf-cardiff"
    "MCM Comic Con London - 2024 05 May" = "202405_mcmldn"
    "Insomina Gaming Festival - i72" = "igfestuki72"
    "UKCGF BRISTOL - 2024 03 Mar" = "20240316_ukcgf-bristol"
    "MegaconLive London - 2024 01 Jan" = "202401-megacon-london"
    "MCM Comic Con Birmingham - 2023 12 Dec" = "202312-mcm-brum"
    "MCM Comic Con London - 2023 10 Oct" = "202310-mcm-london"
    "Film & Comic Con Cardiff - 2023 10 Oct" = "202310_cfcc"
    "BEWT HORROR 20231014" = "20231014_bewt-horror"
    "MCM Comic Con London - 2023 05 May" = "202305-mcm-london"
    "Wales Comic Con - 2023 05 May" = "202305_wales-comic-con"
    "Star Wars Celebration - 2023 04 Apr" = "202304_star-wars-celebration"
    "Insomina Gaming Festival - I70" = "igfestuki70"
    "COSXPO - 2023 04 Apr" = "cosxpo2023"
    "MegaconLive Birmingham - 2023 03 Mar" = "202303-megacon-birmingham"
    "Wales Comic Con - 2022 12 Dec" = "202212_wales-comic-con"
    "MCM Comic Con Birmingham - 2022 11 Nov" = "202211-mcm-birmingham"
    "MCM Comic Con London - 2022 10 Oct" = "202210_mcm-london"
    "Insomina Gaming Festival - I69" = "igfestuki69"
    "Comic Con Wales - 2022 08 Aug" = "202208-comic-con-wales"
    "MCM Comic Con London - 2022 05 May" = "202205-mcm_london"
    "COSXPO - 2022 04 Apr" = "cosxpo2022"
    "Destination Star Trek Birmingham 2019" = "20191025_dst"
    "EGX - 2019" = "20191019_egx"
    "Dragondaze - 2019" = "20191005_dragondaze"
    "Film & Comic Con Cardiff - 2019 09 Sept" = "201909_cfcc"
    "Cardiff Internation Tattoo Convention - 2019 07 Jul" = "citc2019"
    "As December Falls @ FUEL ROCK CLUB - 2019.06.21" = "20190621_Fuel-adf"
    "MCM Comic Con London - 2019 05 May" = "201905_mcm-london"
    "Geekedfest - 2019 05 May" = "201905_geekedfest"
    "Insomina Gaming Festival - I64" = "igfestuki64"
    "COSXPO - 2019 04 Apr" = "cosxpo2019"
    "MCM Comic Con Birmingham - 2019 03 Mar" = "201903_mcm-birmingham"
    "Film & Comic Con Cardiff - 2019 03 Mar" = "201903_cfcc"
    "Skybot Geekmas Time Meet Up" = "20181215_skybot_xmas"
    "Optimus 4 - 2018 10 Oct"= "201810_optimus4"
    "MCM Comic Con London - 2018 10 Oct" = "201810_mcm-london"
    "Dragondaze - 2018" = "201810_dragondaze"
    "Film & Comic Con Cardiff - 2018 09 Sep" = "201809_cfcc"
    "RTX London 2018" = "201809_rtx"
    "ETMM @ FUEL ROCK CLUB - 2018.08.19" = "etmm"
    "Cardiff Internation Tattoo Convention - 2018 07 Jul" = "citc2018"
    "MCM Comic Con London - 2018 05 May" = "201805_mcm-london"
    "Film & Comic Con Cardiff - 2018 05 May" = "201805_cfcc"
    "Optimus 3 - 2018 04 Apr" = "201804_optimus3"
    "COSXPO - 2018 04 Apr" = "cosxpo2018"
    "MCM Comic Con London - 2017 10 Oct" = "201710_mcm-london"
    "RTX London 2017" = "201710_rtx"
    "Film & Comic Con Cardiff - 2017 09 Sep" = "201709_cfcc"
    "Optimus 2 - 2017 09 Sep" = "201709_optimus2"
    "Anime & Gaming Con - Bristol - 2017 04 Apr" = "201704_agc-bristol"
    "DC - Superwar" = "20170423_dc_superwar"
    "Star Wars Photoshoot - Alderaan Adventures" = "20170422_star_wars_alderaan_adventures"
    "DrWHO PS" = "20170409_drwho-cardiffbay"
    "Film & Comic Con Cardiff - 2017 03 Mar" = "201703_cfcc"
    "Anime & Gaming Con - London - 2017 02 Feb" = "201702_agc-london"
    "Back at BEWT" = "20170211_back_at_bewt"
   


}

$ImageExtensions = @(
    ".jpg",
    ".jpeg",
    ".png",
    ".tif",
    ".tiff",
    ".bmp"
)

# ============================================================
# 2. CHECK CONFIGURATION
# ============================================================

if (-not (Test-Path -LiteralPath $PhotoRoot -PathType Container)) {
    Write-Host "Photo folder does not exist!" -ForegroundColor Red
    return
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "          PHOTO TAG CHECKER             " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# ============================================================
# 3. DOWNLOAD WEBSITE HTML
# ============================================================

Write-Host "`nDownloading website HTML..." -ForegroundColor Cyan

try {
    $html = (Invoke-WebRequest `
        -Uri $HtmlUrl `
        -UseBasicParsing `
        -ErrorAction Stop).Content
}
catch {
    Write-Host "Unable to download website HTML: $_" -ForegroundColor Red
    return
}

# ============================================================
# 4. EXTRACT WEBSITE GALLERY DATA
# ============================================================

Write-Host "Extracting website gallery information..." -ForegroundColor Cyan

$websiteIndex = @{}

$pattern = '(?s)\{\s*url:\s*"[^"]*"\s*,\s*fallbackUrl:\s*"([^"]+)"\s*,\s*tags:\s*(\[[^\]]*\])\s*\}'

$websiteEntries = 0

foreach ($match in [regex]::Matches($html, $pattern)) {

    $imageUrl = $match.Groups[1].Value
    $tagJson = $match.Groups[2].Value

    if ($imageUrl -match '/img/([^/]+)/([^/?#]+)') {

        $gallery = [uri]::UnescapeDataString($Matches[1])
        $filename = [uri]::UnescapeDataString($Matches[2])

# Extract each quoted tag separately from the JavaScript array
$tagValues = @(
    [regex]::Matches($tagJson, '"((?:\\.|[^"\\])*)"') |
        ForEach-Object {
            [System.Text.RegularExpressions.Regex]::Unescape(
                $_.Groups[1].Value
            ).Trim()
        }
)

        $key = "$gallery|$filename".ToLowerInvariant()

        $entry = [PSCustomObject]@{
            Gallery  = $gallery
            Filename = $filename
            Tags     = $tagValues
            URL      = $imageUrl
        }

        if (-not $websiteIndex.ContainsKey($key)) {
            $websiteIndex[$key] = New-Object System.Collections.ArrayList
        }

        [void]$websiteIndex[$key].Add($entry)

        $websiteEntries++
    }
}

Write-Host "Website entries loaded: $websiteEntries" -ForegroundColor Green

# ============================================================
# 5. WINDOWS PHOTO METADATA FUNCTIONS
# ============================================================

$shell = New-Object -ComObject Shell.Application

$columnCache = @{}

function Get-ShellColumnMap {

    param($Folder)

    $columns = @{}

    for ($i = 0; $i -lt 400; $i++) {

        $name = $Folder.GetDetailsOf($null, $i)

        if ([string]::IsNullOrWhiteSpace($name)) {
            continue
        }

        $name = $name.Trim()

        if ($name -match '^(Tags|Keywords)$') {
            $columns.Tags = $i
        }
        elseif ($name -eq "Title") {
            $columns.Title = $i
        }
        elseif ($name -eq "Subject") {
            $columns.Subject = $i
        }
        elseif ($name -eq "Comments") {
            $columns.Comments = $i
        }
    }

    return $columns
}

function Get-PhotoMetadata {

    param(
        [string]$ImagePath,
        $Shell
    )

    $directory = Split-Path $ImagePath
    $filename = Split-Path $ImagePath -Leaf

    $folder = $Shell.Namespace($directory)

    if (-not $folder) {
        return $null
    }

    $file = $folder.ParseName($filename)

    if (-not $file) {
        return $null
    }

    if (-not $columnCache.ContainsKey($directory)) {
        $columnCache[$directory] = Get-ShellColumnMap -Folder $folder
    }

    $columns = $columnCache[$directory]

    $metadata = @{
        Tags     = ""
        Title    = ""
        Subject  = ""
        Comments = ""
    }

    foreach ($property in @("Tags", "Title", "Subject", "Comments")) {

        if ($columns.ContainsKey($property)) {

            $metadata[$property] = $folder.GetDetailsOf(
                $file,
                $columns[$property]
            )
        }
    }

    return $metadata
}

# ============================================================
# 6. FORMAT TAGS FOR DISPLAY
# ============================================================

function Format-TagList {

    param(
        [string[]]$Tags
    )

    $formatted = @(
        foreach ($tag in $Tags) {

            if (-not [string]::IsNullOrWhiteSpace($tag)) {

                '"' + $tag.Trim() + '"'
            }
        }
    )

    return [string]::Join(", ", [string[]]$formatted)
}

# ============================================================
# 7. SCAN LOCAL PHOTOGRAPHS
# ============================================================

Write-Host "`nScanning local photographs..." -ForegroundColor Cyan

$images = @(
    Get-ChildItem `
        -LiteralPath $PhotoRoot `
        -Recurse `
        -File |
        Where-Object {
            $ImageExtensions -contains $_.Extension.ToLowerInvariant()
        }
)

$results = New-Object System.Collections.ArrayList

$totalImages = 0
$matchedImages = 0
$missingImages = 0
$ambiguousImages = 0
$ignoredFolders = 0

$rootPrefix = $PhotoRoot.TrimEnd('\') + '\'

foreach ($image in $images) {

    # Determine local gallery folder

    if ($image.FullName.StartsWith(
        $rootPrefix,
        [System.StringComparison]::OrdinalIgnoreCase
    )) {

        $relativePath = $image.FullName.Substring($rootPrefix.Length)

        $localGallery = ($relativePath -split '[\\/]')[0]
    }
    else {
        $localGallery = "(root)"
    }

    # Check gallery mapping

    if (-not $GalleryMapping.ContainsKey($localGallery)) {
        $ignoredFolders++
        continue
    }

    $websiteGallery = $GalleryMapping[$localGallery]

    $totalImages++

    Write-Host "Processing: $($image.Name)" -ForegroundColor Gray

    # Find website match

    $key = "$websiteGallery|$($image.Name)".ToLowerInvariant()

    $websiteTags = @()
    $matchStatus = ""

    if ($websiteIndex.ContainsKey($key)) {

        $candidates = @($websiteIndex[$key].ToArray())

        if ($candidates.Count -eq 1) {

            $websiteTags = @($candidates[0].Tags)

            $matchStatus = "Matched"
            $matchedImages++
        }
        else {

            $matchStatus = "Ambiguous"
            $ambiguousImages++
        }
    }
    else {

        $matchStatus = "Not on website"
        $missingImages++
    }

    # Read local photo metadata

    $metadata = Get-PhotoMetadata `
        -ImagePath $image.FullName `
        -Shell $shell

    if ($null -eq $metadata) {

        $metadata = @{
            Tags     = ""
            Title    = ""
            Subject  = ""
            Comments = ""
        }
    }

    # Preserve raw local tags

    $photoTagsRaw = [string]$metadata.Tags

    # Windows Shell returns tags as a delimited string.
    # Split on commas and semicolons.

    $photoTagsArray = @(
        $photoTagsRaw -split '[;,]' |
            ForEach-Object {
                $_.Trim()
            } |
            Where-Object {
                $_ -ne ""
            }
    )

    # Format display tags separately

    $websiteTagsDisplay = Format-TagList -Tags $websiteTags
    $photoTagsDisplay = Format-TagList -Tags $photoTagsArray

    # Store results

    [void]$results.Add(
        [PSCustomObject]@{

            LocalFolder      = $localGallery
            Image            = $image.Name

            WebsiteTags      = $websiteTagsDisplay
            PhotoTags        = $photoTagsDisplay

            # Original arrays for comparison
            WebsiteTagsArray = @($websiteTags)
            PhotoTagsArray   = @($photoTagsArray)

            TagsMatched      = $false
            MatchStatus      = $matchStatus
        }
    )
}



# ============================================================
# 8. COMPARE TAGS (CASE INSENSITIVE)
# ============================================================

Write-Host "`nChecking for tag differences..." -ForegroundColor Cyan

foreach ($item in $results) {

    # Create case-insensitive sets of complete tags.
    # Original tag values remain unchanged.

    $website = New-Object 'System.Collections.Generic.HashSet[string]' (
        [System.StringComparer]::OrdinalIgnoreCase
    )

    $local = New-Object 'System.Collections.Generic.HashSet[string]' (
        [System.StringComparer]::OrdinalIgnoreCase
    )

    foreach ($tag in $item.WebsiteTagsArray) {

        if (-not [string]::IsNullOrWhiteSpace($tag)) {
            [void]$website.Add($tag.Trim())
        }
    }

    foreach ($tag in $item.PhotoTagsArray) {

        if (-not [string]::IsNullOrWhiteSpace($tag)) {
            [void]$local.Add($tag.Trim())
        }
    }

    # Compare complete individual tags

    $item.TagsMatched = $website.SetEquals($local)
}

# Only show photographs where tags differ

$differences = @(
    $results | Where-Object {
        -not $_.TagsMatched
    }
)



# ============================================================
# 9. FINAL REPORT
# ============================================================

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "          TAG DIFFERENCE REPORT         " -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

Write-Host "Website entries:       $websiteEntries"
Write-Host "Images processed:      $totalImages"
Write-Host "Website matches:       $matchedImages" -ForegroundColor Green
Write-Host "Not on website:        $missingImages" -ForegroundColor Yellow
Write-Host "Ambiguous matches:     $ambiguousImages" -ForegroundColor Yellow
Write-Host "Ignored folders:       $ignoredFolders"
Write-Host "Tag differences:       $($differences.Count)" -ForegroundColor Cyan
Write-Host "Tags matching:         $($results.Count - $differences.Count)" -ForegroundColor Green

if ($differences.Count -gt 0) {

    Write-Host ""
    Write-Host "PHOTOGRAPHS WITH DIFFERENT TAGS:" -ForegroundColor Cyan

    foreach ($item in $differences) {

        Write-Host ""
        Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray

        Write-Host "Folder:       $($item.LocalFolder)"
        Write-Host "Image:        $($item.Image)"

        Write-Host "Website Tags: $($item.WebsiteTags -join ', ')" -ForegroundColor Yellow
        Write-Host "Photo Tags:   $($item.PhotoTags -join ', ')" -ForegroundColor Cyan

        Write-Host "Tags Matched: $($item.TagsMatched)"
        Write-Host "Match Status: $($item.MatchStatus)"
    }
}
else {

    Write-Host ""
    Write-Host "All website and photo tags match!" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================"
