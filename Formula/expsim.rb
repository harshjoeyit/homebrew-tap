# Update `version` and `sha256` from each GitHub Release in:
#   https://github.com/harshjoeyit/expense-simplified/releases

class Expsim < Formula
  desc "Local-first personal expense tracking"
  homepage "https://github.com/harshjoeyit/expense-simplified"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/harshjoeyit/homebrew-tap/releases/download/v#{version}/expense-simplified-#{version}-macos-arm64.tar.gz"
      sha256 "d813fb527408cc1d157a510d31f1fa8d4d8c6bf8c0f3c2fd73fec13f663c1013"
    end
  end

  # Uncomment when Linux releases are enabled:
  # on_linux do
  #   if Hardware::CPU.intel?
  #     url "https://github.com/harshjoeyit/homebrew-tap/releases/download/v#{version}/expense-simplified-#{version}-linux-x64.tar.gz"
  #     sha256 "SHA256_LINUX_X64"
  #   end
  # end

  def install
    if OS.mac?
      (libexec/"expsim.app").install Dir["*"]
      bin.install_symlink libexec/"expsim.app/Contents/MacOS/expsim" => "expsim"
    else
      (libexec/"expsim").install Dir["*"]
      bin.install_symlink libexec/"expsim/bin/expsim" => "expsim"
    end
  end

  def caveats
    <<~EOS
      On macOS, expsim is currently unsigned. If Gatekeeper blocks the first launch, run:
        xattr -dr com.apple.quarantine "#{opt_libexec}/expsim.app"
    EOS
  end

  test do
    assert_path_exists bin/"expsim"
  end
end
