@echo off
title Kelvan Studio - Offline 55+ Hindi Fonts Downloader
echo ==============================================================
echo  Kelvan Text Studio - Downloading 53 Open-Source Hindi Fonts
echo  Uses Google Fonts official API (100%% reliable TTF files)
echo ==============================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ProgressPreference='SilentlyContinue'; ^
   if (!(Test-Path 'fonts')) { New-Item -ItemType Directory -Path 'fonts' | Out-Null }; ^
   $fonts = @(@{Name="Rozha One"; Query="Rozha+One"; File="RozhaOne.ttf"}, @{Name="Yatra One"; Query="Yatra+One"; File="YatraOne.ttf"}, @{Name="Modak"; Query="Modak"; File="Modak.ttf"}, @{Name="Jaini"; Query="Jaini"; File="Jaini.ttf"}, @{Name="Jaini Purva"; Query="Jaini+Purva"; File="JainiPurva.ttf"}, @{Name="Gajraj One"; Query="Gajraj+One"; File="GajrajOne.ttf"}, @{Name="Bakbak One"; Query="Bakbak+One"; File="BakbakOne.ttf"}, @{Name="Amita"; Query="Amita:wght@400;700"; File="Amita.ttf"}, @{Name="Tillana"; Query="Tillana:wght@500;700;800"; File="Tillana.ttf"}, @{Name="Kalam"; Query="Kalam:wght@400;700"; File="Kalam.ttf"}, @{Name="Alkatra"; Query="Alkatra:wght@500;700"; File="Alkatra.ttf"}, @{Name="Ranga"; Query="Ranga:wght@400;700"; File="Ranga.ttf"}, @{Name="Dekko"; Query="Dekko"; File="Dekko.ttf"}, @{Name="Gotu"; Query="Gotu"; File="Gotu.ttf"}, @{Name="Laila"; Query="Laila:wght@500;700"; File="Laila.ttf"}, @{Name="Kurale"; Query="Kurale"; File="Kurale.ttf"}, @{Name="Arya"; Query="Arya:wght@400;700"; File="Arya.ttf"}, @{Name="Baloo 2"; Query="Baloo+2:wght@600;800"; File="Baloo2.ttf"}, @{Name="Eczar"; Query="Eczar:wght@600;800"; File="Eczar.ttf"}, @{Name="Palanquin Dark"; Query="Palanquin+Dark:wght@500;700"; File="PalanquinDark.ttf"}, @{Name="Tiro Devanagari Marathi"; Query="Tiro+Devanagari+Marathi"; File="TiroDevanagariMarathi.ttf"}, @{Name="Tiro Devanagari Hindi"; Query="Tiro+Devanagari+Hindi"; File="TiroDevanagariHindi.ttf"}, @{Name="Tiro Devanagari Sanskrit"; Query="Tiro+Devanagari+Sanskrit"; File="TiroDevanagariSanskrit.ttf"}, @{Name="Annapurna SIL"; Query="Annapurna+SIL:wght@400;700"; File="AnnapurnaSIL.ttf"}, @{Name="Inknut Antiqua"; Query="Inknut+Antiqua:wght@600;800"; File="InknutAntiqua.ttf"}, @{Name="Vesper Libre"; Query="Vesper+Libre:wght@500;700;900"; File="VesperLibre.ttf"}, @{Name="Sahitya"; Query="Sahitya:wght@400;700"; File="Sahitya.ttf"}, @{Name="Sumana"; Query="Sumana:wght@400;700"; File="Sumana.ttf"}, @{Name="Sura"; Query="Sura:wght@400;700"; File="Sura.ttf"}, @{Name="Asar"; Query="Asar"; File="Asar.ttf"}, @{Name="Karma"; Query="Karma:wght@500;700"; File="Karma.ttf"}, @{Name="Martel"; Query="Martel:wght@700;900"; File="Martel.ttf"}, @{Name="Halant"; Query="Halant:wght@500;700"; File="Halant.ttf"}, @{Name="Glegoo"; Query="Glegoo:wght@400;700"; File="Glegoo.ttf"}, @{Name="Kadwa"; Query="Kadwa:wght@400;700"; File="Kadwa.ttf"}, @{Name="Rhodium Libre"; Query="Rhodium+Libre"; File="RhodiumLibre.ttf"}, @{Name="Anek Devanagari"; Query="Anek+Devanagari:wght@500;800"; File="AnekDevanagari.ttf"}, @{Name="Teko"; Query="Teko:wght@500;700"; File="Teko.ttf"}, @{Name="Khand"; Query="Khand:wght@500;700"; File="Khand.ttf"}, @{Name="Rajdhani"; Query="Rajdhani:wght@600;700"; File="Rajdhani.ttf"}, @{Name="Sarpanch"; Query="Sarpanch:wght@600;800;900"; File="Sarpanch.ttf"}, @{Name="Poppins"; Query="Poppins:wght@600;800;900"; File="Poppins.ttf"}, @{Name="Mukta"; Query="Mukta:wght@600;800"; File="Mukta.ttf"}, @{Name="Hind"; Query="Hind:wght@500;700"; File="Hind.ttf"}, @{Name="Palanquin"; Query="Palanquin:wght@500;700"; File="Palanquin.ttf"}, @{Name="Biryani"; Query="Biryani:wght@700;900"; File="Biryani.ttf"}, @{Name="Pragati Narrow"; Query="Pragati+Narrow:wght@400;700"; File="PragatiNarrow.ttf"}, @{Name="Cambay"; Query="Cambay:wght@400;700"; File="Cambay.ttf"}, @{Name="Jaldi"; Query="Jaldi:wght@400;700"; File="Jaldi.ttf"}, @{Name="Khula"; Query="Khula:wght@600;800"; File="Khula.ttf"}, @{Name="Martel Sans"; Query="Martel+Sans:wght@700;900"; File="MartelSans.ttf"}, @{Name="Sarala"; Query="Sarala:wght@400;700"; File="Sarala.ttf"}, @{Name="Yantramanav"; Query="Yantramanav:wght@700;900"; File="Yantramanav.ttf"}); ^
   $i = 0; $ok = 0; ^
   foreach ($f in $fonts) { ^
     $i++; $out = Join-Path 'fonts' $f.File; ^
     if (Test-Path $out) { Write-Host ('['+$i+'/'+$fonts.Count+'] Already exists: ' + $f.Name); $ok++; continue }; ^
     try { ^
       $css = (Invoke-WebRequest -Uri ('https://fonts.googleapis.com/css2?family=' + $f.Query) -Headers @{'User-Agent'='Mozilla/5.0 (Windows NT 6.1; rv:10.0) Gecko/20100101 Firefox/10.0'} -UseBasicParsing).Content; ^
       $matches = [regex]::Matches($css, 'https://fonts\.gstatic\.com/[^\)]+\.ttf'); ^
       if ($matches.Count -gt 0) { ^
         $url = $matches[$matches.Count - 1].Value; ^
         Invoke-WebRequest -Uri $url -OutFile $out -UseBasicParsing; ^
         Write-Host ('['+$i+'/'+$fonts.Count+'] Downloaded: ' + $f.Name) -ForegroundColor Green; ^
         $ok++; ^
       } else { ^
         Write-Host ('['+$i+'/'+$fonts.Count+'] Skipped (no TTF): ' + $f.Name) -ForegroundColor Yellow; ^
       } ^
     } catch { ^
       Write-Host ('['+$i+'/'+$fonts.Count+'] Failed: ' + $f.Name) -ForegroundColor Red; ^
     } ^
   }; ^
   Write-Host ''; ^
   Write-Host ('Done! ' + $ok + ' fonts saved in fonts\ folder for offline & CorelDraw use.') -ForegroundColor Cyan"
echo.
pause
