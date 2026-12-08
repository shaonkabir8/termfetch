TERMUX_PKG_HOMEPAGE=https://github.com/shaonkabir8/termfetch
TERMUX_PKG_DESCRIPTION="Fast, animated, colorized system-info fetcher for Termux — neofetch and friends in one pure-bash file"
TERMUX_PKG_LICENSE="MIT"
TERMUX_PKG_MAINTAINER="shaonkabir8 <your@email.com>"
TERMUX_PKG_VERSION=1.0.0
TERMUX_PKG_SRCURL=https://github.com/shaonkabir8/termfetch/archive/refs/tags/v${TERMUX_PKG_VERSION}.tar.gz
TERMUX_PKG_SHA256=REPLACE_WITH_REAL_SHA256

# Optional runtime: termux-api for battery/wifi/notifications; jq for parsing
TERMUX_PKG_RECOMMENDS="termux-api, jq"

termux_step_make_install() {
  install -Dm755 termfetch "$TERMUX_PREFIX/bin/termfetch"
  # bash completion
  install -d "$TERMUX_PREFIX/share/bash-completion/completions"
  "$TERMUX_PREFIX/bin/termfetch" --completion bash \
    > "$TERMUX_PREFIX/share/bash-completion/completions/termfetch"
  # zsh completion
  install -d "$TERMUX_PREFIX/share/zsh/site-functions"
  "$TERMUX_PREFIX/bin/termfetch" --completion zsh \
    > "$TERMUX_PREFIX/share/zsh/site-functions/_termfetch"
}
