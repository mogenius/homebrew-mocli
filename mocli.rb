class Mocli < Formula
  desc "View your mogenius account in style from your CLI environment!"
  homepage "https://www.mogenius.com"
  
  version "3.2.0"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-darwin-arm64.tar.gz"
      sha256 "177c1e7c835611b9ae73e0a6eafd4e50946106eb9b7c120d8eaf010e88997327"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-darwin-amd64.tar.gz"
      sha256 "4fc3096ca60c65e1d76f71f38e308ff44d0e38b11d747db0180a844a115f51fb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-linux-amd64.tar.gz"
        sha256 "f5eeed71bb57c1600a46b1dab8254f8987683b9c4aefce5cd3fd57c80aa2ee8e"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-linux-386.tar.gz"
        sha256 "46254f917b43e0243e0b83bef5a4efd22248d6e38f6bff5abf835f9ac0cb1669"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-linux-arm64.tar.gz"
        sha256 "a8df1165e6b74383a4969676960e6e4cb8bf410f1ed65378eb465718d3c760d4"
      else
        url "https://github.com/mogenius/homebrew-mocli/releases/download/v3.2.0/mocli-v3.2.0-linux-arm.tar.gz"
        sha256 "5f7d5bc9f940d836afb6c77eb96fad2731c3f6f0f9c5b0cf4df6954b15dd663c"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-v3.2.0-darwin-arm64" => "mocli"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-v3.2.0-darwin-amd64" => "mocli"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-v3.2.0-linux-amd64" => "mocli"
      else
        # Installation steps for Linux 386
        bin.install "mocli-v3.2.0-linux-386" => "mocli"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-v3.2.0-linux-arm64" => "mocli"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-v3.2.0-linux-arm" => "mocli"
      end
    end
  end
end
end
