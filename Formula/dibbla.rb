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
  version "1.3.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.1/dibbla_1.3.1_darwin_amd64.tar.gz"
      sha256 "e272f9f3bc559f9b6a22bd2dea1a11aa2269186af1312da65ee95102236c3ec2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.1/dibbla_1.3.1_darwin_arm64.tar.gz"
      sha256 "f8b75dbd8b643865cf88884fd3638c115bb651c1237166a8167e0d0365dcb361"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.1/dibbla_1.3.1_linux_amd64.tar.gz"
      sha256 "96a84bb1ab064432a1f990c06704fc670085a2a6f380afebda75df9501be681e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.1/dibbla_1.3.1_linux_arm64.tar.gz"
      sha256 "2f44b1185f203124982366eb72afb502aac9aedcf79499bad3215c46fece555f"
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
