# typed: false
# frozen_string_literal: true

# Rendered by .github/workflows/release.yml from
# .github/homebrew/dibbla.rb.tmpl. DO NOT EDIT IN THE TAP.
#
# Checksums here are taken from the release's final checksums.txt, i.e.
# *after* macOS notarization and Windows signing have replaced the
# artifacts. Edit the template in dibbla-cli, not the generated formula.
class Dibbla < Formula
  desc "Dibbla CLI for managing Dibbla applications"
  homepage "https://dibbla.com"
  version "1.2.98"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.98/dibbla_1.2.98_darwin_amd64.tar.gz"
      sha256 "c4c14c78d29fed4eca5f1913827a4aa7477b60b8d954d4b53d8232169177eace"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.98/dibbla_1.2.98_darwin_arm64.tar.gz"
      sha256 "aa7de23daf5f46f6d560ffd1716127e9706f3e14cf711ffeb65d5087ea857aa6"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.98/dibbla_1.2.98_linux_amd64.tar.gz"
      sha256 "018ddaa13f30c36791f50a80972c66c0d8c19644d1aabba76243a1ffec7d5b6e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.98/dibbla_1.2.98_linux_arm64.tar.gz"
      sha256 "9cb8a1344ce4d8fa30997f265fea6846b2f9f0e1198e7d1e75cf0e38aed3eb3b"
    end
  end

  # Declared once at class level. GoReleaser used to duplicate this block
  # into all four CPU branches; it is identical in every one of them.
  def install
    bin.install "dibbla"
    # Runs `dibbla completion <shell>` for bash, zsh and fish and installs
    # the output into the right prefix for each.
    generate_completions_from_executable(bin/"dibbla", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dibbla --version")
  end
end
