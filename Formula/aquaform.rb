class Aquaform < Formula
  desc "Migration-agnostic engine for Terraform repo migrations"
  homepage "https://github.com/launchdarkly-labs/aquaform"
  version "0.2.0"
  license "MIT"

  # Binary release for macOS ARM64 (Apple Silicon)
  # Intel Macs and Linux would need separate builds - for now this supports M-series Macs
  if Hardware::CPU.arm? && OS.mac?
    # Use GitHub API URL for internal repo support
    # Requires HOMEBREW_GITHUB_API_TOKEN to be set to a token with repo access
    url "https://api.github.com/repos/launchdarkly-labs/aquaform/releases/assets/469909841",
        headers: ["Accept: application/octet-stream",
                  "Authorization: token #{ENV['HOMEBREW_GITHUB_API_TOKEN']}"]
    sha256 "006c21a6c795989fb1f75eaa683a0604febe492f863aceac1405d2a18818f838"
  else
    odie "Binary builds are currently only available for macOS ARM64 (Apple Silicon). For other platforms, please build from source: https://github.com/launchdarkly-labs/aquaform#building"
  end

  def install
    bin.install "aquaform"
  end

  test do
    # Run capabilities command and verify it outputs valid JSON with expected structure
    output = shell_output("#{bin}/aquaform capabilities")
    assert_match(/"aquaform"/, output)
    assert_match(/"version"/, output)

    # Verify the help command works
    assert_match(/aquaform: the act layer over aquamodel/, shell_output("#{bin}/aquaform --help"))
  end
end
