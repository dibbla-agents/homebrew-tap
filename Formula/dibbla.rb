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
  version "1.2.96"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.96/dibbla_1.2.96_darwin_amd64.tar.gz"
      sha256 "d48062f9c914a0f7d2c360e443a811a2e3c23e775c9a81a66ba5ac4a5662e439"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.96/dibbla_1.2.96_darwin_arm64.tar.gz"
      sha256 "eef177ceff0580301c3d9669f8dc3f73d5b74a451ed22b55e32111c250fc8010"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.96/dibbla_1.2.96_linux_amd64.tar.gz"
      sha256 "8da57ed865aefb83317228b9fccd87ab44a84219764c856c0f110985abff652e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.96/dibbla_1.2.96_linux_arm64.tar.gz"
      sha256 "03169d75c0b89a1190b25f9e0fbb9c06aed66c8cddf94af1aefedcac396a612b"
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
