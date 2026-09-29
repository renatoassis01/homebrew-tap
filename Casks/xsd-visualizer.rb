cask "xsd-visualizer" do
  arch arm: "arm64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "b847f857fd41df417b0bd1c53c6dd54d0a8d226d9af037e1ae51b774bd856c0b",
         intel: "e251a0f9b5e80b9a86eae02823edaf291fc5244aa538bfd32818c47910745343"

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
