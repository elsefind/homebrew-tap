class Elsefind < Formula
  desc "Search independent archives and manage local dir2mcp servers"
  homepage "https://github.com/elsefind/elsefind-cli"
  license "MIT"

  depends_on "elsefind/tap/dir2mcp"
  depends_on "python@3.15"

  on_macos do
    on_intel do
      url "https://github.com/elsefind/elsefind-cli/releases/download/v0.1.0/elsefind-cli_0.1.0_darwin_amd64.tar.gz"
      sha256 "a2addfa0c21f23d0bbdd79ea42e827ae9791aca9e6003a1fc78ce94b42e64e14"
    end
    on_arm do
      url "https://github.com/elsefind/elsefind-cli/releases/download/v0.1.0/elsefind-cli_0.1.0_darwin_arm64.tar.gz"
      sha256 "fa4d1beeea1f8202367a1a98351ff79f9b4f397f2c3a5e3c14cc38612e531788"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/elsefind/elsefind-cli/releases/download/v0.1.0/elsefind-cli_0.1.0_linux_amd64.tar.gz"
      sha256 "5b580da389d38e339364284e03274e68fd02800fac3b3607efd6977f51726ccf"
    end
    on_arm do
      url "https://github.com/elsefind/elsefind-cli/releases/download/v0.1.0/elsefind-cli_0.1.0_linux_arm64.tar.gz"
      sha256 "b48b3032ae96f0dcb894ff7e1f43939f1a934ca4301822ef31433dc29e28fd5a"
    end
  end

  def install
    # The historical dirstral formula owns the legacy command.
    bin.install "elsefind"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/elsefind --version")
    system bin/"elsefind", "demo", "--check", "--port", free_port.to_s
  end
end
