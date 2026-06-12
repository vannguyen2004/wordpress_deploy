#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}Starting WordPress Deployment...${NC}"

# Check if inventory exists
if [ ! -f "production_inventory/hosts.yaml" ]; then
    echo -e "${RED}Error: Inventory file not found!${NC}"
    exit 1
fi

# Syntax check
echo -e "${YELLOW}Checking playbook syntax...${NC}"
ansible-playbook -i ./production_inventory/hosts.yaml playbooks/deploy-wordpress.yaml --syntax-check
if [ $? -ne 0 ]; then
    echo -e "${RED}Syntax check failed!${NC}"
    exit 1
fi

Dry run
echo -e "${YELLOW}Running dry-run...${NC}"
ansible-playbook -i ./production_inventory/hosts.yaml playbooks/deploy-wordpress.yaml --check

read -p "Do you want to continue with actual deployment? (yes/no): " confirm
if [ "$confirm" != "yes" ]; then
    echo -e "${RED}Deployment cancelled${NC}"
    exit 1
fi

# Actual deployment
echo -e "${GREEN}Starting actual deployment...${NC}"
ansible-playbook -i ./production_inventory/hosts.yaml playbooks/deploy-wordpress.yaml

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ WordPress deployed successfully!${NC}"
    echo -e "${GREEN}Visit: http://web.nguyenhv.id.vn${NC}"
else
    echo -e "${RED}✗ Deployment failed!${NC}"
    exit 1
fi