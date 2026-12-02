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
  version "1.2.93"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.93/dibbla_1.2.93_darwin_amd64.tar.gz"
      sha256 "e7377a1e0a101b703f1c0ec30a54e0ea70658b5d0819c3f975160758968cbe30"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.93/dibbla_1.2.93_darwin_arm64.tar.gz"
      sha256 "794c9ff63d2475fbe35d5cf232c220033fed02a8defe2c92cd19d8dbd784fb43"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.93/dibbla_1.2.93_linux_amd64.tar.gz"
      sha256 "e4644b9826519b2c5c127048a0c6a38bd60b2801040ea97d5006be8a4276c970"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.93/dibbla_1.2.93_linux_arm64.tar.gz"
      sha256 "cfcee6d7099b4a01aa677e338006c1106a190edd66aed54f280a42099bfa5b53"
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
