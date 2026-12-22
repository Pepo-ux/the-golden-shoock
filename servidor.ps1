param([int]$Port=8787)
$root=Split-Path -Parent $MyInvocation.MyCommand.Path
$saves=Join-Path $root 'saves'; $file=Join-Path $saves 'save.json'
New-Item -ItemType Directory -Force -Path $saves | Out-Null
$l=New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$Port/")
$l.Start()
$mime=@{'.html'='text/html; charset=utf-8';'.png'='image/png';'.ico'='image/x-icon'}
$last=Get-Date; $task=$null
while($l.IsListening){
  if(-not $task){$task=$l.GetContextAsync()}
  if($task.Wait(1000)){
    $c=$task.Result; $task=$null; $last=Get-Date
    $p=$c.Request.Url.AbsolutePath; $r=$c.Response; $b=$null
    if($p -eq '/api/save'){
      if($c.Request.HttpMethod -eq 'POST'){
        $sr=New-Object IO.StreamReader($c.Request.InputStream,[Text.Encoding]::UTF8)
        [IO.File]::WriteAllText($file,$sr.ReadToEnd(),(New-Object Text.UTF8Encoding $false)); $sr.Close()
        $r.StatusCode=204
      } else {
        $r.ContentType='application/json'
        if(Test-Path $file){$b=[IO.File]::ReadAllBytes($file)}else{$b=[Text.Encoding]::UTF8.GetBytes('null')}
      }
    } elseif($p -eq '/api/ping'){ $r.StatusCode=204 }
    else {
      if($p -eq '/'){$p='/index.html'}
      $f=[IO.Path]::GetFullPath((Join-Path $root $p.TrimStart('/')))
      $ext=[IO.Path]::GetExtension($f).ToLower()
      if($f.StartsWith($root) -and $mime.ContainsKey($ext) -and (Test-Path $f -PathType Leaf)){
        $r.ContentType=$mime[$ext]; $b=[IO.File]::ReadAllBytes($f)
      } else { $r.StatusCode=404 }
    }
    if($b){ $r.ContentLength64=$b.Length; $r.OutputStream.Write($b,0,$b.Length) }
    $r.Close()
  } elseif(((Get-Date)-$last).TotalSeconds -gt 30){ break }
}
$l.Stop()
