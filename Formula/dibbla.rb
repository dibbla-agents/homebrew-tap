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
  version "1.3.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.2/dibbla_1.3.2_darwin_amd64.tar.gz"
      sha256 "d01158b73cf01943992e06ffcc9f45a3f0b49b7b61d25a9ad5f0c212310b2a53"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.2/dibbla_1.3.2_darwin_arm64.tar.gz"
      sha256 "f97e549a850879a1c34204fc38388958e85e38ceb5a52b914d9dab1a2dc1c3f8"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.2/dibbla_1.3.2_linux_amd64.tar.gz"
      sha256 "6ffb8fad58619b669feb1fe8c10defbe7c13724ff3ca427a6a63fb83f8019cb7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.2/dibbla_1.3.2_linux_arm64.tar.gz"
      sha256 "afac9c170dfe8491c130274227a29d34c8d567927848b92e6563f80d5806c99b"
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
