class Aquaform < Formula
  desc "Migration-agnostic engine for Terraform repo migrations"
  homepage "https://github.com/launchdarkly/aquaform"
  version "0.2.0-dec134e"
  license "MIT"

  # Binary release for macOS ARM64 (Apple Silicon)
  # Intel Macs and Linux would need separate builds - for now this supports M-series Macs
  if Hardware::CPU.arm? && OS.mac?
    # `release.yml` publishes one `build-<sha>` release per push to main, so the asset id and
    # sha256 below pin one specific main build — bump all three of version/url/sha256 together.
    # The api.github.com asset URL is what reaches a private repo; it needs
    # HOMEBREW_GITHUB_API_TOKEN set to a token with repo read access.
    url "https://api.github.com/repos/launchdarkly/aquaform/releases/assets/509150409",
        headers: ["Accept: application/octet-stream",
                  "Authorization: token #{ENV['HOMEBREW_GITHUB_API_TOKEN']}"]
    sha256 "ab58e25a53ff5f8871d607a010e41bd219b263c29f15bce055f342c1df73effc"
  else
    odie "Binary builds are currently only available for macOS ARM64 (Apple Silicon). For other platforms, please build from source: https://github.com/launchdarkly/aquaform#building"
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
