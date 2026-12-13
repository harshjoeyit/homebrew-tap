# Update `version` and `sha256` from each GitHub Release in:
#   https://github.com/harshjoeyit/expense-simplified/releases

cask "expsim" do
  version "1.0.1"
  sha256 "fd06795f6727d7761d96cb5d634490378bdc58aa66ac3ad54abf9e16de77b281"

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
    On macOS, expsim is currently unsigned. If Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/expsim.app"
  EOS
end
