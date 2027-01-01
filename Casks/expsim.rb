# Update `version` and `sha256` from each GitHub Release in:
#   https://github.com/harshjoeyit/expense-simplified/releases

cask "expsim" do
  version "3.1.0"
  sha256 "690e82e78d0a4fa7323dd7f69b5493eb3ebf0a9c61c1ed11cc893613e13fcc31"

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
