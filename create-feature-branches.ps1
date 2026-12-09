

param(
    [string]$heading_one,
    [string]$heading_two
)

# ==========================================
# VARIABLES - ONLY CHANGE THESE TWO
# ==========================================

$heading_one = "Cheese"
$heading_two = "Steak"


# ==========================================
# AUTOMATIC VARIABLES
# ==========================================

$file_name = "index.html"

$branch_one = "feature/$($heading_one.ToLower())"
$branch_two = "feature/$($heading_two.ToLower())"


# ==========================================
# FUNCTIONS
# ==========================================

function Stop-IfFailed {
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Git command failed. Stopping script."
        exit 1
    }
}


# ==========================================
# READY BLOCK
# ==========================================

Write-Host "Updating main..."

git fetch origin
Stop-IfFailed

git switch main
Stop-IfFailed

git pull --ff-only origin main
Stop-IfFailed

# Record the starting point for both branches
$starting_commit = git rev-parse main


# ==========================================
# FEATURE BRANCH ONE
# ==========================================

if (git show-ref --verify --quiet "refs/heads/$branch_one") {
    Write-Host "Branch $branch_one already exists. Stopping."
    exit 1
}

if (git show-ref --verify --quiet "refs/remotes/origin/$branch_one") {
    Write-Host "Remote branch $branch_one already exists. Stopping."
    exit 1
}

git switch -c $branch_one $starting_commit
Stop-IfFailed

(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$heading_one</h1>" | Set-Content $file_name -NoNewline

git add $file_name
Stop-IfFailed

git commit -m "Update heading to $heading_one"
Stop-IfFailed

git push -u origin $branch_one
Stop-IfFailed


# ==========================================
# FEATURE BRANCH TWO
# ==========================================

git switch main
Stop-IfFailed

if (git show-ref --verify --quiet "refs/heads/$branch_two") {
    Write-Host "Branch $branch_two already exists. Stopping."
    exit 1
}

if (git show-ref --verify --quiet "refs/remotes/origin/$branch_two") {
    Write-Host "Remote branch $branch_two already exists. Stopping."
    exit 1
}

git switch -c $branch_two $starting_commit
Stop-IfFailed

(Get-Content $file_name -Raw) -replace '<h1>.*?</h1>', "<h1>$heading_two</h1>" | Set-Content $file_name -NoNewline

git add $file_name
Stop-IfFailed

git commit -m "Update heading to $heading_two"
Stop-IfFailed

git push -u origin $branch_two
Stop-IfFailed


# ==========================================
# FINISH
# ==========================================

git switch main
Stop-IfFailed

Write-Host ""
Write-Host "Both feature branches created and pushed!"
Write-Host "$branch_one"
Write-Host "$branch_two"
Write-Host ""

git status
