#!/bin/bash

# Exit immediately if a command exits with a non-zero status
trap 'error "An unexpected error occurred. Exiting."' ERR

# Color codes for terminal output
RED="\033[0;31m"
YELLOW="\033[1;33m"
GREEN="\033[0;32m"
BLUE="\033[0;36m"
RESET="\033[0m"

# Function to display error messages and exit
error() {
    echo -e "${RED}[ERROR] $1${RESET}"
    exit 1
}

# Function to display warning messages
warning() {
    echo -e "${YELLOW}[WARNING] $1${RESET}"
}

# Function to display success messages
success() {
    echo -e "${GREEN}[SUCCESS] $1${RESET}"
}

# Function to display informational messages
info() {
    echo -e "${BLUE}[INFO] $1${RESET}"
}

# Function to set up Python virtual environment
function venv_setup() {
    info "Setting up Python virtual environment..."
    if [ ! -d "venv" ]; then
        python3 -m venv venv || error "Failed to create virtual environment."
        success "Virtual environment created successfully."
    else
        warning "Virtual environment already exists. Skipping creation."
    fi

    source venv/bin/activate || error "Failed to activate virtual environment."
    success "Virtual environment activated."
}

# Function to install pip and required Python packages
function pip_setup() {
    info "Installing required Python packages..."
    pip install --upgrade pip || error "Failed to upgrade pip."
    pip install -r requirements.txt || error "Failed to install required packages."
    success "Required Python packages installed successfully."
}

# Function to install jupyter kernel for the venv
function kernel_setup() {
    info "Installing jupyter kernel for venv..."
    ipython kernel install --user --name=venv || error "Failed to install jupyter kernel."
    success "Installed jupyter kernel in local venv."
}

# Function to set up .gitignore file
function gitignore_setup() {
    info "Setting up .gitignore..."
    if [ ! -f ".gitignore" ]; then
        echo -e "venv/\n__pycache__/\n*.pyc\n.env\n" > .gitignore || error "Failed to create .gitignore."
        success ".gitignore created successfully."
    else
        warning ".gitignore already exists. Skipping creation."
    fi
}

# Function to quickly run tests using pytest
function quick_test() {
    info "Running quick tests..."
    pytest tests/ || error "Tests failed."
    success "All tests passed successfully."
}

# Main setup function to orchestrate the setup process
setup() {
    venv_setup
    pip_setup
    kernel_setup
    gitignore_setup
    quick_test
}

# Call the main setup function
setup