
# ==========================================
# VARIABLES
# ==========================================

$animal_one = "fox"
$animal_two = "dog"

$file_name = "index.html"

$h1_one = "Fox"
$h1_two = "Dog"

$branch_one = "feature/$animal_one-h1"
$branch_two = "feature/$animal_two-h1"

$commit_one = "Update heading to $h1_one"
$commit_two = "Update heading to $h1_two"


# ==========================================
# READY BLOCK
# ==========================================

# Make sure we start on main
git switch main
git pull origin main


# ==========================================
# FEATURE BRANCH ONE
# ==========================================

git switch -c $branch_one

# Replace the existing H1
(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$h1_one</h1>" | Set-Content $file_name -NoNewline

git add $file_name
git commit -m $commit_one
git push -u origin $branch_one


# ==========================================
# FEATURE BRANCH TWO
# ==========================================

git switch main
git pull origin main

git switch -c $branch_two

# Replace the existing H1
(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$h1_two</h1>" | Set-Content $file_name -NoNewline

git add $file_name
git commit -m $commit_two
git push -u origin $branch_two


# ==========================================
# FINISH
# ==========================================

git switch main

Write-Host ""
Write-Host "Both feature branches have been created and pushed."
Write-Host "Branch one: $branch_one"
Write-Host "Branch two: $branch_two"
Write-Host ""
git status
