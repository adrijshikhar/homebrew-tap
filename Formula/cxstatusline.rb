class Cxstatusline < Formula
  desc "Customizable statusline for OpenAI Codex CLI"
  homepage "https://cxstatusline.adrijshikhar.dev"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adrijshikhar/cxstatusline/releases/download/v#{version}/cxstatusline-#{version}-darwin-arm64.tar.gz"
      sha256 "7bdad83b65f8308109840c4b1323e7a26c559c883b1edc3b727d52944adeae8f"
    end
    on_intel do
      url "https://github.com/adrijshikhar/cxstatusline/releases/download/v#{version}/cxstatusline-#{version}-darwin-x64.tar.gz"
      sha256 "a2beb7e69db71e7f1cbf4060ac138d2fa9541bf5a747106efb8e77d8d13af6bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adrijshikhar/cxstatusline/releases/download/v#{version}/cxstatusline-#{version}-linux-arm64.tar.gz"
      sha256 "0ddcbe8d72810a9c68c184c05ca61681097f136d72d6518466145baed57da0e5"
    end
    on_intel do
      url "https://github.com/adrijshikhar/cxstatusline/releases/download/v#{version}/cxstatusline-#{version}-linux-x64.tar.gz"
      sha256 "290272697d127a7bc7de23c2be4b4580fe75f3e44e7cd4b9a10ea38119c4e9ae"
    end
  end

  def install
    bin.install "cxstatusline"
  end

  test do
    assert_equal "cxstatusline #{version}", shell_output("#{bin}/cxstatusline --version").strip
  end
end
