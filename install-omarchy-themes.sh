#!/bin/bash
# Omarchy Community Themes Installer
# Installs verified public themes from GitHub/GitLab
# Run: chmod +x install-omarchy-themes.sh && ./install-omarchy-themes.sh

THEMES_DIR="$HOME/.config/omarchy/themes"
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

mkdir -p "$THEMES_DIR"
cd "$THEMES_DIR" || exit 1

installed=0
skipped=0
failed=0

install_theme() {
    local url="$1"
    local name="$2"
    
    if [ -d "$name" ]; then
        echo -e "${YELLOW}⏭ Skipping${NC} $name (already installed)"
        ((skipped++))
    else
        echo -e "${BLUE}📦 Installing${NC} $name..."
        if git clone --depth 1 -q "$url" "$name" 2>/dev/null; then
            echo -e "${GREEN}✓ Installed${NC} $name"
            ((installed++))
        else
            echo -e "${RED}✗ Failed${NC} $name"
            ((failed++))
        fi
    fi
}

echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "${BLUE}       🎨 Omarchy Community Themes Installer        ${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "Installing to: $THEMES_DIR\n"

# All verified public themes (92 total)
install_theme "https://github.com/vyrx-dev/omarchy-aamis-theme" "aamis"
install_theme "https://github.com/JJDizz1L/aetheria" "aetheria"
install_theme "https://github.com/Grenish/omarchy-akane-theme" "akane"
install_theme "https://github.com/guilhermetk/omarchy-all-hallows-eve-theme" "all-hallows-eve"
install_theme "https://github.com/tahfizhabib/omarchy-amberbyte-theme" "amberbyte"
install_theme "https://github.com/vale-c/omarchy-arc-blueberry" "arc-blueberry"
install_theme "https://github.com/davidguttman/archwave" "archwave"
install_theme "https://github.com/tahfizhabib/omarchy-artzen-theme" "artzen"
install_theme "https://github.com/bjarneo/omarchy-ash-theme" "ash"
install_theme "https://github.com/bjarneo/omarchy-aura-theme" "aura"
install_theme "https://github.com/abhijeet-swami/omarchy-ayaka-theme" "ayaka"
install_theme "https://github.com/Hydradevx/omarchy-azure-glow-theme" "azure-glow"
install_theme "https://github.com/HANCORE-linux/omarchy-batou-theme" "batou"
install_theme "https://github.com/somerocketeer/omarchy-bauhaus-theme" "bauhaus"
install_theme "https://github.com/HANCORE-linux/omarchy-blackgold-theme" "black-gold"
install_theme "https://github.com/HANCORE-linux/omarchy-blackturq-theme" "black-turq"
install_theme "https://github.com/mishonki3/omarchy-bliss-theme" "bliss"
install_theme "https://github.com/dotsilva/omarchy-bluedotrb-theme" "bluedotrb"
install_theme "https://github.com/hipsterusername/omarchy-blueridge-dark-theme" "blueridge-dark"
install_theme "https://github.com/scar45/omarchy-c64-theme" "c64"
install_theme "https://github.com/Luquatic/omarchy-catppuccin-dark" "catppuccin-mocha-dark"
install_theme "https://github.com/Grey-007/citrus-cynapse" "citrus-cynapse"
install_theme "https://github.com/hoblin/omarchy-cobalt2-theme" "cobalt2"
install_theme "https://github.com/noahljungberg/omarchy-darcula-theme" "darcula"
install_theme "https://github.com/HANCORE-linux/omarchy-demon-theme" "demon"
install_theme "https://github.com/dotsilva/omarchy-dotrb-theme" "dotrb"
install_theme "https://github.com/ShehabShaef/omarchy-drac-theme" "drac"
install_theme "https://github.com/catlee/omarchy-dracula-theme" "dracula"
install_theme "https://github.com/eldritch-theme/omarchy" "eldritch"
install_theme "https://github.com/celsobenedetti/omarchy-evergarden" "evergarden"
install_theme "https://github.com/TyRichards/omarchy-felix-theme" "felix"
install_theme "https://github.com/bjarneo/omarchy-fireside-theme" "fireside"
install_theme "https://github.com/euandeas/omarchy-flexoki-dark-theme" "flexoki-dark"
install_theme "https://github.com/euandeas/omarchy-flexoki-light-theme" "flexoki-light"
install_theme "https://github.com/abhijeet-swami/omarchy-forest-green-theme" "forest-green"
install_theme "https://github.com/bjarneo/omarchy-frost-theme" "frost"
install_theme "https://github.com/bjarneo/omarchy-futurism-theme" "futurism"
install_theme "https://github.com/tahayvr/omarchy-gold-rush-theme" "gold-rush"
install_theme "https://gitlab.com/bhavabhuthi/omarchy-gornergrat-station-theme" "gornergrat-station"
install_theme "https://github.com/zillamtt/omarchy-green-city" "green-city"
install_theme "https://github.com/kalk-ak/omarchy-green-garden-theme" "green-garden"
install_theme "https://github.com/zillamtt/omarchy-grudark" "grudark"
install_theme "https://github.com/jordan-ops/omarchy-GTA-theme" "gta"
install_theme "https://github.com/joaquinmeza/omarchy-hakker-green-theme" "hakker-green"
install_theme "https://github.com/RiO7MAKK3R/omarchy-infernium-dark-theme" "infernium"
install_theme "https://github.com/komagata/omarchy-kawasaki-foundry-theme" "kawasaki-foundry"
install_theme "https://github.com/ItsABigIgloo/omarchy-mapquest-theme" "mapquest"
install_theme "https://github.com/steve-lohmeyer/omarchy-mars-theme" "mars"
install_theme "https://github.com/HANCORE-linux/omarchy-mechanoonna-theme" "mechanoonna"
install_theme "https://github.com/JaxonWright/omarchy-midnight-theme" "midnight"
install_theme "https://github.com/hipsterusername/omarchy-milkmatcha-light-theme" "milky-matcha"
install_theme "https://github.com/Swarnim114/omarchy-monochrome-theme" "monochrome"
install_theme "https://github.com/bjarneo/omarchy-monokai-theme" "monokai"
install_theme "https://github.com/somerocketeer/omarchy-nagai-poolside-theme" "nagai-poolside"
install_theme "https://github.com/monoooki/omarchy-neo-sploosh-theme" "neo-sploosh"
install_theme "https://github.com/RiO7MAKK3R/omarchy-neovoid-theme" "neovoid"
install_theme "https://github.com/bjarneo/omarchy-nes-theme" "nes"
install_theme "https://github.com/RiO7MAKK3R/omarchy-omacarchy-theme" "omacarchy"
install_theme "https://github.com/sc0ttman/omarchy-one-dark-pro-theme" "one-dark-pro"
install_theme "https://github.com/imbypass/omarchy-pandora-theme" "pandora"
install_theme "https://github.com/bjarneo/omarchy-pina-theme" "pina"
install_theme "https://github.com/ITSZXY/pink-blood-omarchy-theme" "pink-blood"
install_theme "https://github.com/bjarneo/omarchy-pulsar-theme" "pulsar"
install_theme "https://github.com/bochamaakram/purple-haze" "purple-haze"
install_theme "https://github.com/Grey-007/purple-moon" "purple-moon"
install_theme "https://github.com/dotsilva/omarchy-purplewave-theme" "purplewave"
install_theme "https://github.com/atif-1402/omarchy-rainynight-theme" "rainy-night"
install_theme "https://github.com/rondilley/omarchy-retropc-theme" "retropc"
install_theme "https://github.com/guilhermetk/omarchy-rose-pine-dark" "rose-pine-dark"
install_theme "https://github.com/HANCORE-linux/omarchy-roseofdune-theme" "rose-of-dune"
install_theme "https://github.com/bjarneo/omarchy-sakura-theme" "sakura"
install_theme "https://github.com/HANCORE-linux/omarchy-sapphire-theme" "sapphire"
install_theme "https://github.com/HANCORE-linux/omarchy-shadesofjade-theme" "shades-of-jade"
install_theme "https://github.com/bjarneo/omarchy-snow-theme" "snow"
install_theme "https://github.com/Gazler/omarchy-solarized-theme" "solarized"
install_theme "https://github.com/dfrico/omarchy-solarized-light-theme" "solarized-light"
install_theme "https://github.com/motorsss/omarchy-solarizedosaka-theme" "solarized-osaka"
install_theme "https://github.com/TyRichards/omarchy-space-monkey-theme" "space-monkey"
install_theme "https://github.com/rondilley/omarchy-sunset-theme" "sunset"
install_theme "https://github.com/tahayvr/omarchy-sunset-drive-theme" "sunset-drive"
install_theme "https://github.com/TyRichards/omarchy-super-game-bro-theme" "super-game-bro"
install_theme "https://github.com/omacom-io/omarchy-synthwave84-theme" "synthwave-84"
install_theme "https://github.com/Ahmad-Mtr/omarchy-temerald-theme" "temerald"
install_theme "https://github.com/HANCORE-linux/omarchy-thegreek-theme" "the-greek"
install_theme "https://github.com/Justin-De-Sio/omarchy-tokyoled-theme" "tokyo-night-oled"
install_theme "https://github.com/leonardobetti/omarchy-tycho" "tycho"
install_theme "https://github.com/thmoee/omarchy-vesper-theme" "vesper"
install_theme "https://github.com/tahayvr/omarchy-vhs80-theme" "vhs80"
install_theme "https://github.com/vyrx-dev/omarchy-void-theme" "void"
install_theme "https://github.com/hipsterusername/omarchy-waveform-dark-theme" "waveform-dark"
install_theme "https://github.com/HANCORE-linux/omarchy-whitegold-theme" "white-gold"

echo -e "\n${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ Installed:${NC} $installed"
echo -e "${YELLOW}⏭ Skipped:${NC} $skipped"
if [ $failed -gt 0 ]; then
    echo -e "${RED}✗ Failed:${NC} $failed"
fi
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "\n🎨 Apply themes with: ${GREEN}Super + Shift + T${NC}"
