# frozen_string_literal: true

cask "jshow" do
  version "3.0.0"
  sha256 "b647ae3ff621c05bd44d6b0cb20b61a0893e56cc83b817cf77951eedc87193a4"

  url "https://github.com/Stephan1226/jshow/releases/download/v#{version}/jshow-#{version}-arm64.zip"
  name "jshow"
  desc "Screen recorder and video editor with on-device captions"
  homepage "https://github.com/Stephan1226/jshow"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "jshow.app"
end
