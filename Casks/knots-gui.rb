cask "knots-gui" do
    arch arm: "arm64", intel: "x86_64"
  
    version "29.5.1"
    sha256 arm:   "b8580ef4d64d626d47da71b60bb27d108c82f20dac490100913b21dba751c578",
           intel: "109038608e94db0f7610a95388cc82ccca2c0ef06b1652c1ff84987386e45646"
  
    url "https://bitcoinknots.org/files/29.x/29.5.1.knots20260508/bitcoin-29.5.1.knots20260508-#{arch}-apple-darwin.zip"
    name "Bitcoin Knots"
    desc "Bitcoin node"
    homepage "https://bitcoinknots.org/"
  
    depends_on macos: ">= :big_sur"
  
    # Renamed for consistency: app name is different in the Finder and in a shell.
    app "Bitcoin-Qt.app", target: "Bitcoin Knots.app"
  
    preflight do
      set_permissions "#{staged_path}/Bitcoin-Qt.app", "0755"
    end
  
    zap trash: "~/Library/Preferences/org.bitcoin.Bitcoin-Qt.plist"
end