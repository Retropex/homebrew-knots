cask "knots-gui" do
    arch arm: "arm64", intel: "x86_64"
  
    version "29.4.2"
    sha256 arm:   "325d222cd02e2d5e678124d86adfc5f69ab3de6e278d49ba6385888ca2c99d9f",
           intel: "225f6bfa7d674979b8cb987bb7168f7b02183d88a79b82846ebfab998f0516d9"
  
    url "https://bitcoinknots.org/files/29.x/29.4.2.knots20260508/bitcoin-29.4.2.knots20260508-#{arch}-apple-darwin.zip"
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