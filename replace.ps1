Get-ChildItem -Path . -Filter *.html -Recurse | ForEach-Object {
    $path = $_.FullName
    (Get-Content $path) -replace '\./assets', '/assets' | Set-Content $path
}
