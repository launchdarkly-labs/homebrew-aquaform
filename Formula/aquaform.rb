class Aquaform < Formula
  desc "Migration-agnostic engine for Terraform repo migrations"
  homepage "https://github.com/launchdarkly/aquaform"
  version "0.9.0"
  license "MIT"

  # Binary release for macOS ARM64 (Apple Silicon)
  # Intel Macs and Linux would need separate builds - for now this supports M-series Macs
  if Hardware::CPU.arm? && OS.mac?
    # Pinned to the `v0.9.0` release asset — bump version/url/sha256 together for each release.
    # The api.github.com asset URL is what reaches a private repo; it needs
    # HOMEBREW_GITHUB_API_TOKEN set to a token with repo read access.
    url "https://api.github.com/repos/launchdarkly/aquaform/releases/assets/509382590",
        headers: ["Accept: application/octet-stream",
                  "Authorization: token #{ENV['HOMEBREW_GITHUB_API_TOKEN']}"]
    sha256 "5a74561dfc3a07dd62be1b139b29d915eecf8dcf462d88d9f61c40a6d988172f"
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
