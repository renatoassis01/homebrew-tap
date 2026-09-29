cask "xsd-visualizer" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "979be7633fe5ede3f97572ef17620ae87501181c442625646d9c9e21d70aa110",
         intel: "06edcfab045be101d04a6f7deb277c45d0891d4da4a4f046b3b191120c2a44fb"

  url "https://github.com/renatoassis01/xsd-visualizer/releases/download/v#{version}/XsdVisualizer-#{version}-macos-#{arch}.dmg"
  name "XSD Visualizer"
  desc "Explore XSD and WSDL, generate sample XML and SOAP envelopes, compare schemas"
  homepage "https://github.com/renatoassis01/xsd-visualizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "XSD Visualizer.app"

  # O app não tem assinatura Apple Developer ID: sem isso o macOS bloqueia a primeira abertura.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/XSD Visualizer.app"],
        writable_paths: ["{{appdir}}/XSD Visualizer.app"]
  end

  zap trash: "~/Library/Application Support/XsdVisualizer"
end
