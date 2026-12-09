
# ==========================================
# VARIABLES - ONLY CHANGE THESE TWO
# ==========================================

$heading_one = "Frog"
$heading_two = "Fish"


# ==========================================
# AUTOMATIC VARIABLES
# ==========================================

$branch_one = "feature/$($heading_one.ToLower())"
$branch_two = "feature/$($heading_two.ToLower())"

$file_name = "index.html"


# ==========================================
# READY BLOCK
# ==========================================

git switch main
git pull origin main


# ==========================================
# FEATURE BRANCH ONE
# ==========================================

git switch -c $branch_one

(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$heading_one</h1>" | Set-Content $file_name -NoNewline

git add $file_name
git commit -m "Update heading to $heading_one"
git push -u origin $branch_one


# ==========================================
# FEATURE BRANCH TWO
# ==========================================

git switch main
git pull origin main

git switch -c $branch_two

(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$heading_two</h1>" | Set-Content $file_name -NoNewline

git add $file_name
git commit -m "Update heading to $heading_two"
git push -u origin $branch_two


# ==========================================
# FINISH
# ==========================================

git switch main

Write-Host ""
Write-Host "Both feature branches created and pushed."
Write-Host "Branch one: $branch_one"
Write-Host "Branch two: $branch_two"
Write-Host ""

git status
