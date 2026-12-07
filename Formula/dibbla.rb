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
  version "1.2.95"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.95/dibbla_1.2.95_darwin_amd64.tar.gz"
      sha256 "aa6ccdc5ca9b882a7a25e9ca174e4e2c51f2bb8205d0873859577847fe36ce6d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.95/dibbla_1.2.95_darwin_arm64.tar.gz"
      sha256 "467a92e03dedd1382a04aa6c11d8a1b8f59ffd59f6fdf02700543f3c2a2a1ec1"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.95/dibbla_1.2.95_linux_amd64.tar.gz"
      sha256 "e35c8de9f2e080de44565514370ec18b43b4a27902c2a83add91fa41193cd5ae"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.95/dibbla_1.2.95_linux_arm64.tar.gz"
      sha256 "4bd39eea098456e29f3bdb2fe0fdb7fc5b8f1a907cdda0b472231d6989d85cac"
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
