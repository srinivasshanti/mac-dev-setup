#!/bin/bash
# ==============================================
# 🌈 Interactive Mac Developer Setup Script
# Author: Your Name
# Description: Choose what to install, customize your setup easily!
# ==============================================

# ---------- Styling ----------
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${CYAN}🚀 Welcome to the Interactive Mac Developer Setup Wizard!${NC}"
echo "Let's make your Mac ready for development, your way 😎"
echo "-------------------------------------------------------------"

# ---------- Step 1: Xcode Command Line Tools ----------
if ! xcode-select -p &>/dev/null; then
  echo -e "${YELLOW}🛠 Installing Xcode Command Line Tools...${NC}"
  xcode-select --install
else
  echo -e "${GREEN}✅ Xcode Command Line Tools already installed.${NC}"
fi

# ---------- Step 2: Homebrew ----------
if ! command -v brew &>/dev/null; then
  echo -e "${YELLOW}🍺 Installing Homebrew...${NC}"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo -e "${GREEN}✅ Homebrew already installed.${NC}"
fi

brew update

# ---------- Function: Ask User ----------
ask_install() {
  read -p "👉 Do you want to install $1? (y/n): " choice
  if [[ $choice == [Yy]* ]]; then
    echo -e "${YELLOW}⏳ Installing $1...${NC}"
    eval "$2"
    echo -e "${GREEN}✅ Installed $1!${NC}"
  else
    echo -e "${RED}🚫 Skipped $1.${NC}"
  fi
}

# ---------- Step 3: Core Tools ----------
echo -e "\n${CYAN}🧰 CORE DEVELOPER TOOLS${NC}"
ask_install "Git" "brew install git"
ask_install "CMake" "brew install cmake"
ask_install "Ninja" "brew install ninja"
ask_install "Python 3" "brew install python"
ask_install "Node.js" "brew install node"
ask_install "wget" "brew install wget"
ask_install "jq (JSON parser)" "brew install jq"
ask_install "GitHub CLI (gh)" "brew install gh"

# ---------- Step 4: IDEs & Editors ----------
echo -e "\n${CYAN}💻 IDEs & CODE EDITORS${NC}"
ask_install "Visual Studio Code" "brew install --cask visual-studio-code"
ask_install "iTerm2 (better terminal)" "brew install --cask iterm2"
ask_install "JetBrains CLion (C++ IDE)" "brew install --cask clion"
ask_install "Sublime Text" "brew install --cask sublime-text"

# ---------- Step 5: Git Configuration ----------
echo -e "\n${CYAN}⚙️ GIT CONFIGURATION${NC}"
read -p "Enter your Git username: " gitname
read -p "Enter your Git email: " gitemail
git config --global user.name "$gitname"
git config --global user.email "$gitemail"
git config --global core.editor "code --wait"
echo -e "${GREEN}✅ Git configured successfully!${NC}"

# ---------- Step 6: VS Code Extensions ----------
echo -e "\n${CYAN}🧩 VS CODE EXTENSIONS${NC}"
read -p "👉 Install recommended VS Code extensions? (y/n): " install_vscode_ext
if [[ $install_vscode_ext == [Yy]* ]]; then
  echo -e "${YELLOW}⏳ Installing extensions...${NC}"
  code --install-extension ms-vscode.cpptools
  code --install-extension eamodio.gitlens
  code --install-extension twxs.cmake
  code --install-extension ms-vscode.cmake-tools
  code --install-extension ms-python.python
  code --install-extension yzhang.markdown-all-in-one
  code --install-extension redhat.vscode-yaml
  code --install-extension humao.rest-client
  code --install-extension esbenp.prettier-vscode
  echo -e "${GREEN}✅ VS Code extensions installed!${NC}"
else
  echo -e "${RED}🚫 Skipped VS Code extensions.${NC}"
fi

# ---------- Step 7: Optional Tools ----------
echo -e "\n${CYAN}🐳 OPTIONAL TOOLS${NC}"
ask_install "Docker Desktop" "brew install --cask docker"
ask_install "Postman (API testing)" "brew install --cask postman"
ask_install "Notion (notes & docs)" "brew install --cask notion"
ask_install "Raycast (productivity)" "brew install --cask raycast"
ask_install "Rectangle (window manager)" "brew install --cask rectangle"
ask_install "Slack" "brew install --cask slack"
ask_install "Google Chrome" "brew install --cask google-chrome"

# ---------- Step 8: Verification ----------
echo -e "\n${CYAN}🧠 VERIFYING INSTALLATIONS${NC}"
echo "Git: $(git --version 2>/dev/null || echo 'Not installed')"
echo "Python: $(python3 --version 2>/dev/null || echo 'Not installed')"
echo "Node: $(node -v 2>/dev/null || echo 'Not installed')"
echo "CMake: $(cmake --version 2>/dev/null | head -n 1 || echo 'Not installed')"
echo "VS Code: $(code --version 2>/dev/null | head -n 1 || echo 'Not installed')"

echo -e "\n${GREEN}🎉 Setup complete! Your Mac is developer-ready.${NC}"
echo -e "${YELLOW}Tip:${NC} Run ${CYAN}code .${NC} in any folder to open it in VS Code!"
