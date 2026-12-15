{
  lib,
  buildGoModule,
  version ? "unstable",
  src,
}:
buildGoModule {
  pname = "hydectl";
  inherit version;

  inherit src;

  vendorHash = "sha256-jKOE/7ayBc9lTPf8vxYUA+sFj8KeSrYuQVJNC633dYo=";
  proxyVendor = true;

  ldflags = [ "-X hydectl/cmd.Version=${version}" ];

  meta = {
    description = "Command line tool for HyDE";
    homepage = "https://github.com/HyDE-Project/hydectl";
    license = lib.licenses.gpl3Only;
    mainProgram = "hydectl";
    platforms = lib.platforms.linux;
  };
}
