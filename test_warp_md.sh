#!/usr/bin/env bash

# Unit tests for WARP.md file
# This test script validates the content and structure of the WARP.md file

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counters
TESTS_RUN=0
TESTS_PASSED=0
TESTS_FAILED=0

# Test file path
WARP_MD_FILE="WARP.md"

# Helper functions
print_test_header() {
    echo -e "\n${YELLOW}Running: $1${NC}"
}

assert_file_exists() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} File exists: $1"
        return 0
    else
        echo -e "${RED}✗${NC} File does not exist: $1"
        return 1
    fi
}

assert_contains() {
    local file=$1
    local pattern=$2
    local description=$3
    
    if grep -q "$pattern" "$file"; then
        echo -e "${GREEN}✓${NC} $description"
        return 0
    else
        echo -e "${RED}✗${NC} $description"
        echo "   Pattern not found: $pattern"
        return 1
    fi
}

assert_section_exists() {
    local file=$1
    local section=$2
    
    if grep -q "^## $section$" "$file"; then
        echo -e "${GREEN}✓${NC} Section exists: $section"
        return 0
    else
        echo -e "${RED}✗${NC} Section does not exist: $section"
        return 1
    fi
}

run_test() {
    TESTS_RUN=$((TESTS_RUN + 1))
    if "$@"; then
        TESTS_PASSED=$((TESTS_PASSED + 1))
        return 0
    else
        TESTS_FAILED=$((TESTS_FAILED + 1))
        return 1
    fi
}

# Test 1: WARP.md file is added with correct repository overview content
test_repository_overview() {
    print_test_header "Test 1: WARP.md file with correct repository overview content"
    
    local test_passed=0
    
    # Check file exists
    run_test assert_file_exists "$WARP_MD_FILE" || test_passed=1
    
    # Check for Repository Overview section
    run_test assert_section_exists "$WARP_MD_FILE" "Repository Overview" || test_passed=1
    
    # Check for learning repository description
    run_test assert_contains "$WARP_MD_FILE" "learning repository" \
        "Contains 'learning repository' description" || test_passed=1
    
    # Check for DevOps journey mention
    run_test assert_contains "$WARP_MD_FILE" "DevOps" \
        "Contains DevOps reference" || test_passed=1
    
    # Check for initial setup phase mention
    run_test assert_contains "$WARP_MD_FILE" "initial setup phase" \
        "Documents initial setup phase" || test_passed=1
    
    # Check for Repository Structure section
    run_test assert_section_exists "$WARP_MD_FILE" "Repository Structure" || test_passed=1
    
    # Check for expected additions
    run_test assert_contains "$WARP_MD_FILE" "Infrastructure as Code" \
        "Mentions Infrastructure as Code" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "CI/CD pipeline definitions" \
        "Mentions CI/CD pipelines" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Container configurations" \
        "Mentions container configurations" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Automation scripts" \
        "Mentions automation scripts" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Cloud platform integrations" \
        "Mentions cloud platform integrations" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Monitoring and observability" \
        "Mentions monitoring and observability" || test_passed=1
    
    return $test_passed
}

# Test 2: WARP.md includes detailed development workflow and version control instructions
test_development_workflow() {
    print_test_header "Test 2: Development workflow and version control instructions"
    
    local test_passed=0
    
    # Check for Development Workflow section
    run_test assert_section_exists "$WARP_MD_FILE" "Development Workflow" || test_passed=1
    
    # Check for Version Control subsection
    run_test assert_contains "$WARP_MD_FILE" "### Version Control" \
        "Contains Version Control subsection" || test_passed=1
    
    # Check for main branch specification
    run_test assert_contains "$WARP_MD_FILE" "Main branch: \`main\`" \
        "Specifies main branch" || test_passed=1
    
    # Check for commit message guidance
    run_test assert_contains "$WARP_MD_FILE" "commit messages should document what was learned" \
        "Provides commit message guidance" || test_passed=1
    
    # Check for Future Development Areas
    run_test assert_contains "$WARP_MD_FILE" "### Future Development Areas" \
        "Contains Future Development Areas subsection" || test_passed=1
    
    # Check for specific future tools mentions
    run_test assert_contains "$WARP_MD_FILE" "Terraform/CloudFormation" \
        "Mentions Terraform/CloudFormation" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Docker/Kubernetes" \
        "Mentions Docker/Kubernetes" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "GitHub Actions, Jenkins, GitLab CI" \
        "Mentions CI/CD tools" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Ansible playbooks" \
        "Mentions Ansible" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "AWS, Azure, GCP" \
        "Mentions cloud providers" || test_passed=1
    
    return $test_passed
}

# Test 3: WARP.md documents future development areas and notes for adding new components
test_future_development_notes() {
    print_test_header "Test 3: Future development areas and notes for new components"
    
    local test_passed=0
    
    # Check for Notes for Future Development section
    run_test assert_section_exists "$WARP_MD_FILE" "Notes for Future Development" || test_passed=1
    
    # Check for guidance introduction
    run_test assert_contains "$WARP_MD_FILE" "When adding new DevOps components:" \
        "Contains guidance introduction" || test_passed=1
    
    # Check for specific numbered guidelines
    run_test assert_contains "$WARP_MD_FILE" "Create separate directories for each major topic" \
        "Guideline 1: Separate directories" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Include README files explaining the purpose" \
        "Guideline 2: README files" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Document prerequisites and setup steps" \
        "Guideline 3: Prerequisites and setup" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Include example commands and expected outputs" \
        "Guideline 4: Examples and outputs" || test_passed=1
    
    run_test assert_contains "$WARP_MD_FILE" "Add comments in configuration files explaining key decisions" \
        "Guideline 5: Comments in configs" || test_passed=1
    
    # Verify all 5 numbered items exist
    local numbered_items=$(grep -c "^[0-9]\. " "$WARP_MD_FILE")
    if [ "$numbered_items" -eq 5 ]; then
        echo -e "${GREEN}✓${NC} All 5 numbered guidelines present"
        TESTS_RUN=$((TESTS_RUN + 1))
        TESTS_PASSED=$((TESTS_PASSED + 1))
    else
        echo -e "${RED}✗${NC} Expected 5 numbered guidelines, found $numbered_items"
        TESTS_RUN=$((TESTS_RUN + 1))
        TESTS_FAILED=$((TESTS_FAILED + 1))
        test_passed=1
    fi
    
    return $test_passed
}

# Main test execution
main() {
    echo "========================================"
    echo "  WARP.md Unit Tests"
    echo "========================================"
    
    test_repository_overview
    test_development_workflow
    test_future_development_notes
    
    # Print summary
    echo ""
    echo "========================================"
    echo "  Test Summary"
    echo "========================================"
    echo "Tests run:    $TESTS_RUN"
    echo -e "Tests passed: ${GREEN}$TESTS_PASSED${NC}"
    echo -e "Tests failed: ${RED}$TESTS_FAILED${NC}"
    echo "========================================"
    
    if [ $TESTS_FAILED -eq 0 ]; then
        echo -e "${GREEN}All tests passed!${NC}"
        exit 0
    else
        echo -e "${RED}Some tests failed!${NC}"
        exit 1
    fi
}

# Run tests
main
