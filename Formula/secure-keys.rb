class SecureKeys < Formula
  desc 'Secure Keys is a simple tool to manage your secret keys in your iOS project'.freeze
  homepage 'https://github.com/derian-cordoba/secure-keys'.freeze
  url 'https://github.com/derian-cordoba/secure-keys/archive/refs/tags/v3.6.0.tar.gz'.freeze
  sha256 'd9154532902167c3dea89a2d0c7a43b60a3fc68da2e52a278aadfbbac746bc6d'.freeze
  license 'MIT'.freeze
  head 'https://github.com/derian-cordoba/secure-keys'.freeze, branch: 'main'.freeze

  depends_on 'ruby@3.3'
  depends_on macos: :sonoma

  conflicts_with 'secure-keys@1', 'secure-keys@1.0', because: 'both install a `secure-keys` binary'

  def install
    ENV['GEM_HOME'] = libexec
    ENV['GEM_PATH'] = libexec

    system 'gem', 'build', 'secure-keys.gemspec'
    system 'gem', 'install', "secure-keys-#{version}.gem", '--no-document'

    (bin / 'secure-keys').write_env_script libexec / 'bin/secure-keys',
                                           PATH: "#{Formula['ruby@3.3'].opt_bin}:#{libexec}/bin:$PATH",
                                           GEM_HOME: libexec.to_s,
                                           GEM_PATH: libexec.to_s
  end

  test do
    system 'which', 'secure-keys'
    system 'secure-keys', '--help'
    system 'secure-keys', 'validate', '--help'

    assert_match "secure-keys version: v#{version}", shell_output("#{bin}/secure-keys --version")
  end
end
