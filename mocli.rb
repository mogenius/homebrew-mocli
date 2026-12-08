class Mocli < Formula
  desc "View your mogenius account in style from your CLI environment!"
  homepage "https://www.mogenius.com"
  
  version "4.0.0"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-darwin-arm64.tar.gz"
      sha256 "b6b1673493621d63d8452da9d94aa880ad1a233accff2d5453090e8eb56211ee"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-darwin-amd64.tar.gz"
      sha256 "4b5c58445b8db6e79fc5b4b716cde3cf9fb1c4c0dc48b474a96f6c92ed156eda"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-linux-amd64.tar.gz"
        sha256 "a4e7baa8147c5e9f75182cbb2a646e3e6e2e450cbc9b1dc8e5a7b64a1f6080a7"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-linux-386.tar.gz"
        sha256 "93a0df4f4159d4f02da0be93ce33a1486ac53a7d8226220d3105939f3fdb0d51"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-linux-arm64.tar.gz"
        sha256 "c92ae6652ea6455f18be8b31870b3274b37f809b26d9e869301e49a9a4fb897e"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v4.0.0/mocli-v4.0.0-linux-arm.tar.gz"
        sha256 "7e930a068861878bfd6de929cd2f972fbf8f37dcbc67519f5b0f1fda6f299e42"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-v4.0.0-darwin-arm64" => "mocli"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-v4.0.0-darwin-amd64" => "mocli"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-v4.0.0-linux-amd64" => "mocli"
      else
        # Installation steps for Linux 386
        bin.install "mocli-v4.0.0-linux-386" => "mocli"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-v4.0.0-linux-arm64" => "mocli"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-v4.0.0-linux-arm" => "mocli"
      end
    end
  end
end
end
