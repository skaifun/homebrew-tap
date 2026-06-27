cask "reeden" do
  version "1.35.1+669"
  sha256 "6a91aa96a90f6701a7c6a68c60c35cf060bd63ddb055c3e93bc1bf6118c9ff26"

  on_macos do
    url "https://download.reeden.app/Reeden/#{version}/Reeden-#{version}-macos.dmg"
    name "Reeden"
    desc "现代跨平台电子书阅读器"
    homepage "https://reeden.app/"

    livecheck do
      url "https://reeden.app/download"
      regex(%r{href=.*?/Reeden[._-](\d+(?:\.\d+)*\+\d+)-macos\.dmg}i)
      strategy :page_match
    end

    app "Reeden.app"

    zap trash: [
      "~/Library/Application Support/app.reeden",
      "~/Library/Caches/app.reeden",
      "~/Library/HTTPStorages/app.reeden",
      "~/Library/HTTPStorages/app.reeden.binarycookies",
      "~/Library/Preferences/app.reeden.plist",
      "~/Library/WebKit/app.reeden",
    ]
  end
end
