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
  version "1.2.99"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.99/dibbla_1.2.99_darwin_amd64.tar.gz"
      sha256 "f5be9cee6aefdfebde33bcfe3d437e788406b7c2744be5e6651ed046b77e2f4c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.99/dibbla_1.2.99_darwin_arm64.tar.gz"
      sha256 "46592cf6e7e5a3a65f8002d60a09d072e279a28c72e84dfa83cf86d4af9af08a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.99/dibbla_1.2.99_linux_amd64.tar.gz"
      sha256 "763d40314881bdc7cefffe7fd69a9dca9c22aa2f53cfd73c036cee122faac1c7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.99/dibbla_1.2.99_linux_arm64.tar.gz"
      sha256 "92e6024d69d4713449fc91e403e723bfffd65c8119a154ef6522d361668708e8"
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
