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
  version "1.3.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.3/dibbla_1.3.3_darwin_amd64.tar.gz"
      sha256 "21842ef535037efcfa8a20743a8ee78b2c06af934b187ff1fdd730d413b51650"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.3/dibbla_1.3.3_darwin_arm64.tar.gz"
      sha256 "34350eb6cccf0cb3566d580d84a365ad69c1b060e94aef4cd52d5000ade5200f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.3/dibbla_1.3.3_linux_amd64.tar.gz"
      sha256 "4c4d5cb0998da74455b8bb58204d2b8637cae446e80018c4006cb1c7a0ea2a8f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.3.3/dibbla_1.3.3_linux_arm64.tar.gz"
      sha256 "581f02a5c4c61a9982fc800e1c1b569112b5c4f1c445bdcc2ce5f10cff1e1dca"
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
