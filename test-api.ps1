# API Testing Script
Write-Host "Testing Backend API..." -ForegroundColor Cyan

# Test 1: GET all posts (should return empty array initially)
Write-Host "`n1. Testing GET /posts..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Get
    Write-Host "✓ Success: GET /posts returned" -ForegroundColor Green
    Write-Host "Posts count: $($response.Count)" -ForegroundColor Gray
} catch {
    Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 2: Create a new post
Write-Host "`n2. Testing POST /posts..." -ForegroundColor Yellow
try {
    $body = @{
        posterName = "Test User"
        content = "This is a test post from PowerShell script"
    } | ConvertTo-Json

    $response = Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Post -Body $body -ContentType "application/json"
    $postId = $response.id
    Write-Host "✓ Success: Created post with ID: $postId" -ForegroundColor Green
    Write-Host "Post content: $($response.content)" -ForegroundColor Gray
} catch {
    Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 3: GET specific post
Write-Host "`n3. Testing GET /posts/:id..." -ForegroundColor Yellow
if ($postId) {
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:3000/posts/$postId" -Method Get
        Write-Host "✓ Success: Retrieved post $postId" -ForegroundColor Green
        Write-Host "Poster: $($response.posterName)" -ForegroundColor Gray
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Test 4: Update post
Write-Host "`n4. Testing PUT /posts/:id..." -ForegroundColor Yellow
if ($postId) {
    try {
        $updateBody = @{
            content = "Updated content from PowerShell script"
        } | ConvertTo-Json

        $response = Invoke-RestMethod -Uri "http://localhost:3000/posts/$postId" -Method Put -Body $updateBody -ContentType "application/json"
        Write-Host "✓ Success: Updated post $postId" -ForegroundColor Green
        Write-Host "New content: $($response.content)" -ForegroundColor Gray
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Test 5: Create a reply
Write-Host "`n5. Testing POST /posts (create reply)..." -ForegroundColor Yellow
if ($postId) {
    try {
        $replyBody = @{
            posterName = "Reply User"
            content = "This is a reply to the test post"
            replyToId = $postId
        } | ConvertTo-Json

        $response = Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Post -Body $replyBody -ContentType "application/json"
        $replyId = $response.id
        Write-Host "✓ Success: Created reply with ID: $replyId" -ForegroundColor Green
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Test 6: GET replies for post
Write-Host "`n6. Testing GET /posts/:id/replies..." -ForegroundColor Yellow
if ($postId) {
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:3000/posts/$postId/replies" -Method Get
        Write-Host "✓ Success: Retrieved replies for post $postId" -ForegroundColor Green
        Write-Host "Replies count: $($response.Count)" -ForegroundColor Gray
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Test 7: GET all posts (should now have our test data)
Write-Host "`n7. Testing GET /posts (with data)..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Get
    Write-Host "✓ Success: GET /posts returned" -ForegroundColor Green
    Write-Host "Total posts count: $($response.Count)" -ForegroundColor Gray
} catch {
    Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 8: Delete reply
Write-Host "`n8. Testing DELETE /posts/:id (reply)..." -ForegroundColor Yellow
if ($replyId) {
    try {
        Invoke-RestMethod -Uri "http://localhost:3000/posts/$replyId" -Method Delete | Out-Null
        Write-Host "✓ Success: Deleted reply $replyId" -ForegroundColor Green
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Test 9: Delete post
Write-Host "`n9. Testing DELETE /posts/:id..." -ForegroundColor Yellow
if ($postId) {
    try {
        Invoke-RestMethod -Uri "http://localhost:3000/posts/$postId" -Method Delete | Out-Null
        Write-Host "✓ Success: Deleted post $postId" -ForegroundColor Green
    } catch {
        Write-Host "✗ Failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "`n=== All API tests completed! ===" -ForegroundColor Cyan
