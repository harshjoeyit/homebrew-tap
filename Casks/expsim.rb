# Update `version` and `sha256` from each GitHub Release in:
#   https://github.com/harshjoeyit/expense-simplified/releases

cask "expsim" do
  version "2.11.0"
  sha256 "9ad50ced445ed3e73638fd09117a994200e725e7622709cc4877d73aeed7703f"

  url "https://github.com/harshjoeyit/homebrew-tap/releases/download/v#{version}/expense-simplified-#{version}-macos-arm64.tar.gz"
  name "expsim"
  desc "Local-first personal expense tracking"
  homepage "https://github.com/harshjoeyit/expense-simplified"

  depends_on arch: :arm64

  app "expsim.app"

  shimscript = "#{staged_path}/expsim.wrapper.sh"
  binary shimscript, target: "expsim"

  preflight do
    File.write shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/expsim.app/Contents/MacOS/expsim' "$@"
    EOS
    File.chmod 0755, shimscript
  end

  caveats <<~EOS

    expsim is installed! Follow these 2 steps to get started:

    1. Remove the macOS security warning (one-time per install/upgrade):
         xattr -dr com.apple.quarantine "#{appdir}/expsim.app"

    2. Launch the app:
         expsim
  EOS
end
