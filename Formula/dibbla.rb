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
  version "1.2.97"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.97/dibbla_1.2.97_darwin_amd64.tar.gz"
      sha256 "8654306d2878c0b37b79237653269c3d3cd73410d8a7c3e3db3aa7563a4eeece"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.97/dibbla_1.2.97_darwin_arm64.tar.gz"
      sha256 "89f504834d9677f2f377c7ae240bf4e66c49fa92260667e73ea435ad60b33c46"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.97/dibbla_1.2.97_linux_amd64.tar.gz"
      sha256 "c4537cc35da813d6c4fa718adcaccd5c543de25849ca13fd0a9729525e33837e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.97/dibbla_1.2.97_linux_arm64.tar.gz"
      sha256 "a13f408086fa63ea087df3727794c9ae9baec13952e6df90afa4c3b857a5ecb5"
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
