class Mocli < Formula
  desc "View your mogenius account in style from your CLI environment!"
  homepage "https://www.mogenius.com"
  
  version "3.1.0"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-darwin-arm64.tar.gz"
      sha256 "8a06125e1d2932be3934adcb7b93511faf111e3b1401a9d5fdb762454e938b1c"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-darwin-amd64.tar.gz"
      sha256 "cc07afefd9d98857942b12873f13be9a1ae85166577a46a1735a4210bc05395c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-linux-amd64.tar.gz"
        sha256 "1b42af0cbb201a29fee6cb6a9bca4bdbca6a03f1253c833f3e0e1402060ef959"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-linux-386.tar.gz"
        sha256 "7dae3852fe0d9bd00b69fdf482a4e57a22f26bef6d4ede40d48db8391e1a69fc"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-linux-arm64.tar.gz"
        sha256 "2ce7d91eabbcafc333d27e51a3ec916b2bd75a4f6857ed68865d484b63c15927"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.1.0/mocli-v3.1.0-linux-arm.tar.gz"
        sha256 "e0e94d3cdf2e9bf54162b1130af64eadf30802aeedab487ed51f239c575502c7"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-v3.1.0-darwin-arm64" => "mocli"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-v3.1.0-darwin-amd64" => "mocli"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-v3.1.0-linux-amd64" => "mocli"
      else
        # Installation steps for Linux 386
        bin.install "mocli-v3.1.0-linux-386" => "mocli"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-v3.1.0-linux-arm64" => "mocli"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-v3.1.0-linux-arm" => "mocli"
      end
    end
  end
end
end
