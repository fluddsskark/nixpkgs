{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  clang
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "larecomp";
  version = "1.0.9";

  src = fetchFromGitHub {
    owner = "mzzvxm";
    repo = "larecomp";
    tag = "v${finalAttrs.version}";
    hash = "sha256-iYQSljd9uyraqVuzaxfhSVSnbmtHDgtq3e3PsG1HQHc=";
    fetchSubmodules = true;
  };

  buildInputs = [  ];
  nativeBuildInputs = [
    cmake
    clang
  ];

  installPhase = ''
    install -Dm755 larecomp $out/bin/larecomp
  '';

  meta = {
    homepage = "https://larecomp.com/";
    description = "A static recompilation project for Windows, MacOS and Linux (x86-64), built on the ReXGlue SDK.";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ fluddsskark ];
    mainProgram = "larecomp";
  };
})
