$baseUrl = "https://gitea.mschreiber.at"

1..20 | ForEach-Object {
    $repo = "lehrling-$_-prg"
    
    Write-Host "Cloning $repo..."
    git clone "$baseUrl/$repo.git"
}
