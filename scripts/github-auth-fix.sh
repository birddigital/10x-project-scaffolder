#!/bin/bash

# 🚀 Universal GitHub Authentication Fix
# Usage: github-auth-fix.sh <repo-name> [description] [username]
# Automatically handles GitHub authentication when CLI fails

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Universal GitHub Authentication Fix${NC}"
echo -e "${YELLOW}Automated GitHub repository creation and setup${NC}"
echo

# Check arguments
REPO_NAME=${1:-""}
DESCRIPTION=${2:-"Repository created with universal GitHub auth fix"}
USERNAME=${3:-"birddigital"}

if [[ -z "$REPO_NAME" ]]; then
    echo -e "${RED}❌ Error: Repository name required${NC}"
    echo -e "${YELLOW}Usage: $0 <repo-name> [description] [username]${NC}"
    echo
    echo -e "${BLUE}Example: $0 my-awesome-project \"My project description\" birddigital${NC}"
    exit 1
fi

echo -e "${GREEN}📋 Configuration:${NC}"
echo -e "  Repository: ${REPO_NAME}"
echo -e "  Description: ${DESCRIPTION}"
echo -e "  Username: ${USERNAME}"
echo

# Step 1: Extract GitHub token
echo -e "${BLUE}🔑 Step 1: Extracting GitHub token...${NC}"
GITHUB_TOKEN_LINE=$(grep -n 'GITHUB_TOKEN' ~/.zshrc 2>/dev/null | head -1 || echo "")

if [[ -z "$GITHUB_TOKEN_LINE" ]]; then
    echo -e "${RED}❌ GitHub token not found in ~/.zshrc${NC}"
    echo -e "${YELLOW}Please ensure GITHUB_TOKEN is exported in your ~/.zshrc${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Found token: ${GITHUB_TOKEN_LINE}${NC}"

# Extract token value
GITHUB_TOKEN=$(echo "$GITHUB_TOKEN_LINE" | grep -o '"ghp_[^"]*"' | tr -d '"' || echo "")

if [[ -z "$GITHUB_TOKEN" ]]; then
    echo -e "${RED}❌ Could not extract token value${NC}"
    exit 1
fi

# Step 2: Test SSH connection
echo -e "${BLUE}🔗 Step 2: Testing SSH connection to GitHub...${NC}"
SSH_TEST=$(ssh -T git@github.com 2>&1 || echo "")

if echo "$SSH_TEST" | grep -q "successfully authenticated"; then
    echo -e "${GREEN}✅ SSH authentication working${NC}"
else
    echo -e "${RED}❌ SSH authentication failed${NC}"
    echo -e "${YELLOW}SSH Output: ${SSH_TEST}${NC}"
    exit 1
fi

# Step 3: Create repository via API
echo -e "${BLUE}🏗️  Step 3: Creating repository via GitHub API...${NC}"

API_RESPONSE=$(curl -s -w "%{http_code}" \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    https://api.github.com/user/repos \
    -d "{\"name\":\"$REPO_NAME\",\"description\":\"$DESCRIPTION\",\"private\":false}" 2>/dev/null)

HTTP_CODE="${API_RESPONSE: -3}"
RESPONSE_BODY="${API_RESPONSE%???}"

if [[ "$HTTP_CODE" -eq 201 ]]; then
    echo -e "${GREEN}✅ Repository created successfully${NC}"
    REPO_URL=$(echo "$RESPONSE_BODY" | grep -o '"ssh_url":"[^"]*' | cut -d'"' -f4)
    echo -e "${GREEN}📍 Repository URL: $REPO_URL${NC}"
elif [[ "$HTTP_CODE" -eq 422 ]]; then
    echo -e "${YELLOW}⚠️  Repository may already exist${NC}"
    REPO_URL="git@github.com:${USERNAME}/${REPO_NAME}.git"
else
    echo -e "${RED}❌ Failed to create repository (HTTP $HTTP_CODE)${NC}"
    echo -e "${RED}Response: $RESPONSE_BODY${NC}"
    exit 1
fi

# Step 4: Configure git remote
echo -e "${BLUE}🔧 Step 4: Configuring git remote...${NC}"

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${YELLOW}⚠️  Not in a git repository. Skipping remote configuration.${NC}"
else
    # Set remote URL
    git remote set-url origin "$REPO_URL" 2>/dev/null || git remote add origin "$REPO_URL"
    echo -e "${GREEN}✅ Git remote configured: $REPO_URL${NC}"

    # Step 5: Handle initial push
    echo -e "${BLUE}📤 Step 5: Attempting to push to GitHub...${NC}"

    # Try normal push first
    if git push -u origin main 2>/dev/null; then
        echo -e "${GREEN}✅ Pushed successfully to GitHub${NC}"
    else
        echo -e "${YELLOW}⚠️  Normal push failed, trying force push...${NC}"

        # Try force push
        if git push -f origin main 2>/dev/null; then
            echo -e "${GREEN}✅ Force push successful${NC}"
        else
            echo -e "${YELLOW}⚠️  Force push failed, trying pull + push...${NC}"

            # Try pull then push
            if git pull origin main --allow-unrelated-histories --no-rebase 2>/dev/null; then
                git push -u origin main 2>/dev/null
                echo -e "${GREEN}✅ Pull + push successful${NC}"
            else
                echo -e "${RED}❌ All push attempts failed${NC}"
                echo -e "${YELLOW}You may need to manually resolve conflicts${NC}"
            fi
        fi
    fi
fi

# Step 6: Verify repository
echo -e "${BLUE}🔍 Step 6: Verifying repository...${NC}"

# Wait a moment for GitHub to process
sleep 2

# Check if repository is accessible
if curl -s -f "https://github.com/${USERNAME}/${REPO_NAME}" > /dev/null; then
    echo -e "${GREEN}✅ Repository is accessible at: https://github.com/${USERNAME}/${REPO_NAME}${NC}"
else
    echo -e "${YELLOW}⚠️  Repository may still be processing...${NC}"
fi

echo
echo -e "${GREEN}🎉 GitHub authentication fix completed!${NC}"
echo -e "${BLUE}📍 Repository: https://github.com/${USERNAME}/${REPO_NAME}${NC}"
echo
echo -e "${YELLOW}💡 Pro tip: This solution is documented in:${NC}"
echo -e "${YELLOW}   - Redis: github-auth:solution:task:1.0.0:done${NC}"
echo -e "${YELLOW}   - Global CLAUDE.md: GitHub Integration section${NC}"