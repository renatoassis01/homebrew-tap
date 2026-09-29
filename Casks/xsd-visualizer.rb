cask "xsd-visualizer" do
  arch arm: "arm64", intel: "x64"

  version "1.3.1"
  sha256 arm:   "5c4c317cb31e3d5b23e1130f595471c5e8e9da4ffd301957ed0348ea4b21e3c1",
         intel: "ff787c568d7e6530d7945d11020189a29f3678423f4b8e5add34b4ac3277bf5e"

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
