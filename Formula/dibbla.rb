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
  version "1.2.94"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.94/dibbla_1.2.94_darwin_amd64.tar.gz"
      sha256 "addb3e0e16984ed42c637dbe9f74d58aa8b39f45994dc1de12c39e3be502fed3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.94/dibbla_1.2.94_darwin_arm64.tar.gz"
      sha256 "ab73e4e575bafb5e86385f3dce59388cc4d37d9e1f8bb86f8bbb8452998197a3"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.94/dibbla_1.2.94_linux_amd64.tar.gz"
      sha256 "3d1d4f36412023875fadee30810cbea2533e9b570468488251671f7f697ee168"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/dibbla-agents/dibbla-cli/releases/download/v1.2.94/dibbla_1.2.94_linux_arm64.tar.gz"
      sha256 "1cd1103723300c7050a2ff7e4a116d7a7f38e6bcc7b570fb05f5743398614329"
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
