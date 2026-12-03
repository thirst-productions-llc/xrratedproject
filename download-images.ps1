# Downloads all X/R Project images from the live WordPress site into .\images
# Run from the site folder:  powershell -ExecutionPolicy Bypass -File .\download-images.ps1
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
$dest = Join-Path $PSScriptRoot "images"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$urls = @(
  "https://xrratedproject.com/wp-content/uploads/2026/03/1.The-Punisher.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/10.Paranoic.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/11.Trash-Bag-584x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/11.Trash-Bag.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/12.Neck-Pain.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/13.No_-766x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/13.No_.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/15.The-Anorexic-620x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/15.The-Anorexic.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/16.Rusted-Bone-768x879.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/16.Rusted-Bone.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/17.-Little-Ears-712x1024.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/17.-Little-Ears.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/18.Elegance-649x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/18.Elegance.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/19.Wrecking-Ball-768x425.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/19.Wrecking-Ball.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/2.Simile.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/20.A-Good-Man-761x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/20.A-Good-Man.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/21.Follow-The-Rules-709x1536.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/21.Follow-The-Rules.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/23.Excuses-Excuses-764x1536.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/23.Excuses-Excuses.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/24.Honest-Mirror-712x1024.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/24.Honest-Mirror.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/25.2-Twenty-2-AM-768x1014.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/25.2-Twenty-2-AM.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/26.Mantra-768x980.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/26.Mantra.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/27.Cruelty-of-a-Child-757x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/27.Cruelty-of-a-Child.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/28.Incommunicative-708x1024.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/28.Incommunicative.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/29.Invasions-705x1536.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/29.Invasions.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/3.Infant-1423x2048.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/3.Infant.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/30.Instruction-To-Abuse-712x1024.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/30.Instruction-To-Abuse.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/31.Tongue-Tied-768x1514.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/31.Tongue-Tied.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/33.Epitomy-709x1536.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/33.Epitomy.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/34.-Big-Screen-scaled.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/5.Envy_.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/7.They-Know.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/9.Do-Not-Tell-e1781620827497-663x1024.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/9.Do-Not-Tell-e1781620827497.png",
  "https://xrratedproject.com/wp-content/uploads/2026/03/IMG_0943-752x1024.jpeg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/IMG_0943.jpeg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/Little-Ears.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/New-Narcissus-768x786.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/03/New-Narcissus.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/06/28b.Faker_-768x714.png",
  "https://xrratedproject.com/wp-content/uploads/2026/06/28b.Faker_.png",
  "https://xrratedproject.com/wp-content/uploads/2026/06/4.Covet_-661x1536.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/06/4.Covet_.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/06/6.Alone_.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/06/6a.You_.jpg",
  "https://xrratedproject.com/wp-content/uploads/2026/06/8.Complicity.jpg"
)
foreach ($u in $urls) {
  $out = Join-Path $dest ([IO.Path]::GetFileName($u))
  if (Test-Path $out) { Write-Host "skip  $out"; continue }
  Write-Host "get   $u"
  Invoke-WebRequest -Uri $u -OutFile $out -UseBasicParsing
}
Write-Host "Done: $($urls.Count) images in $dest"
