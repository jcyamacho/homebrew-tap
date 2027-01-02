class Soto < Formula
  desc "Manage Git worktrees as workspaces"
  homepage "https://github.com/jcyamacho/soto"
  url "https://github.com/jcyamacho/soto/archive/refs/tags/v0.0.7.tar.gz"
  sha256 "0c5ed3475b0029cfb598ae93bd648ea24c24cbf90005fe471c30babd87672489"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/jcyamacho/soto/internal/cli.version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags)
  end

  test do
    assert_match "soto #{version}", shell_output("#{bin}/soto --version")
  end
end
