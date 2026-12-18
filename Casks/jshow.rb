# frozen_string_literal: true

cask "jshow" do
  version "3.0.1"
  sha256 "9117145d3c523692617edcc4092dc9db9292a2fe9c6091c51ceadfe8c5cffc66"

  url "https://github.com/Stephan1226/jshow/releases/download/v#{version}/jshow-#{version}-arm64.zip"
  name "jshow"
  desc "Screen recorder and video editor with on-device captions"
  homepage "https://github.com/Stephan1226/jshow"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "jshow.app"
end
