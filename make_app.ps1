# Dead Trail Demo as a Windows program, and its installer. Source: the finished public demo folder. Uploads nothing.
param([string]$game,[switch]$NoSetup,[string]$dl)
$ErrorActionPreference='Stop'; $a=$PSScriptRoot; $o="$a\out\Dead Trail Demo"; $u=New-Object Text.UTF8Encoding($false)
if(Test-Path $o){ Remove-Item $o -Recurse -Force }; New-Item -ItemType Directory -Force "$o\licenses" | Out-Null
robocopy "$dl\electron" $o /E /XD locales /XF default_app.asar LICENSE LICENSES.chromium.html version /NFL /NDL /NJH /NJS /NP | Out-Null
New-Item -ItemType Directory -Force "$o\locales" | Out-Null; Copy-Item "$dl\electron\locales\en-US.pak" "$o\locales"; Copy-Item "$dl\electron\LICENSE" "$o\licenses\window.txt"; Copy-Item "$dl\electron\LICENSES.chromium.html" "$o\licenses\window-parts.html"
Rename-Item "$o\electron.exe" 'Dead Trail Demo.exe'; $x="$o\Dead Trail Demo.exe"
& "$dl\r\rcedit-x64.exe" $x --set-icon "$a\inside\icon.ico" --set-version-string ProductName 'Dead Trail Demo' --set-version-string FileDescription 'Dead Trail Demo' --set-version-string CompanyName 'GAM3 Studios' --set-version-string LegalCopyright 'GAM3 Studios' --set-version-string OriginalFilename 'Dead Trail Demo.exe' --set-version-string InternalName 'Dead Trail Demo' --set-file-version 0.29.0 --set-product-version 0.29.0; if($LASTEXITCODE){ throw 'rcedit' }
Add-Type -TypeDefinition @"
using System; using System.IO; using System.Text; using System.Collections.Generic;
public static class Pack { class D { public SortedDictionary<string,object> k=new SortedDictionary<string,object>(StringComparer.Ordinal); }
 static string J(string s){ return "\""+s.Replace("\\","\\\\").Replace("\"","\\\"")+"\""; }
 static void W(D d,StringBuilder b){ b.Append("{\"files\":{"); bool f=true; foreach(var e in d.k){ if(!f)b.Append(','); f=false; b.Append(J(e.Key)).Append(':'); if(e.Value is D) W((D)e.Value,b); else { var v=(long[])e.Value; b.Append("{\"size\":").Append(v[0]).Append(",\"offset\":\"").Append(v[1]).Append("\"}"); } } b.Append("}}"); }
 public static int Make(string outp,string[] full,string[] rel){ var root=new D(); long off=0; for(int i=0;i<full.Length;i++){ var p=rel[i].Split('/'); var d=root; for(int j=0;j<p.Length-1;j++){ object n; if(!d.k.TryGetValue(p[j],out n)){ n=new D(); d.k[p[j]]=n; } d=(D)n; } long s=new FileInfo(full[i]).Length; d.k[p[p.Length-1]]=new long[]{s,off}; off+=s; }
  var sb=new StringBuilder(); W(root,sb); var h=new UTF8Encoding(false).GetBytes(sb.ToString()); int pad=(4-h.Length%4)%4, pay=4+h.Length+pad;
  using(var o=new BinaryWriter(File.Create(outp))){ o.Write((uint)4); o.Write((uint)(4+pay)); o.Write((uint)pay); o.Write((uint)h.Length); o.Write(h); o.Write(new byte[pad]); foreach(var f in full) using(var s=File.OpenRead(f)) s.CopyTo(o.BaseStream,1<<20); } return full.Length; } }
"@
$full=@(); $rel=@(); foreach($f in gci "$a\inside" -File){ $full+=$f.FullName; $rel+=$f.Name }
foreach($f in gci $game -Recurse -File | ? { $_.FullName -notmatch '\\\.git(\\|attributes|ignore)' -and $_.Name -notin 'PLAY.cmd','serve.ps1','sw.js','HOW TO PLAY.txt','README.md','.nojekyll' }){ $full+=$f.FullName; $rel+='game/'+$f.FullName.Substring($game.Length+1).Replace('\','/') }
"files in the program: $([Pack]::Make("$o\resources\app.asar",[string[]]$full,[string[]]$rel))"
$all=gci $o -Recurse; $l=@($all | ? { !$_.PSIsContainer } | % { '  Delete "$INSTDIR\'+$_.FullName.Substring($o.Length+1)+'"' })+@($all | ? { $_.PSIsContainer } | sort { $_.FullName.Length } -Descending | % { '  RMDir "$INSTDIR\'+$_.FullName.Substring($o.Length+1)+'"' }); [IO.File]::WriteAllLines("$a\out\list.nsh",$l,$u)
"program: $([int](($all | measure Length -Sum).Sum/1MB)) MB"
if(-not $NoSetup){ $n="$dl\nsis\nsis-bundle\windows"; $env:NSISDIR=Split-Path (Split-Path (gci "$dl\nsis\nsis-bundle" -Recurse -Filter 'zlib-x86-unicode' | select -First 1).FullName); $s="$a\out\Dead-Trail-Demo-Setup.exe"; & "$n\makensis.exe" /V2 "/DOUT=$s" "/DFILES=$o" "/DLIST=$a\out\list.nsh" "/DHERE=$a" "$a\setup.nsi"; if($LASTEXITCODE){ throw 'makensis' }; "setup: $([int]((Get-Item $s).Length/1MB)) MB" }