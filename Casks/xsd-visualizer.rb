cask "xsd-visualizer" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "5b66a2b361a61be700f41a83037e6b596e43bb632882a851da96cfa70a7f2870",
         intel: "e5e540239c727365b8ffbb84ae8c3eda47009aee6d3320808624c39c3a357e69"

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
