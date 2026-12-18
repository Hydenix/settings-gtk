{
  lib,
  stdenvNoCC,
  src,
  python3,
  gtk3,
  gobject-introspection,
  wrapGAppsHook3,
  makeWrapper,
  kdePackages,
}:
let
  python = python3.withPackages (ps: [ ps.pygobject3 ]);
in
stdenvNoCC.mkDerivation {
  pname = "hyde-settings";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  nativeBuildInputs = [
    wrapGAppsHook3
    gobject-introspection
    makeWrapper
  ];
  buildInputs = [ gtk3 ];

  dontConfigure = true;
  dontBuild = true;
  dontWrapGApps = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 settings.py $out/lib/hyde/settings.py
    sed -i '1s|.*|#!${python}/bin/python3|' $out/lib/hyde/settings.py

    # hyde-shell runs settings.sh; the upstream one execs /usr/bin/python3.
    printf '#!/usr/bin/env sh\n# @name: settings\n# @short: Open HyDE Settings\nexec %s/bin/hyde-settings "$@"\n' "$out" > settings.sh
    install -Dm755 settings.sh $out/lib/hyde/settings.sh

    cp -r applications $out/share-applications
    mkdir -p $out/share
    mv $out/share-applications $out/share/applications

    # upstream Exec needs hyde-shell on PATH, which launchers don't have
    sed -i -E "s|^Exec=.*|Exec=$out/bin/hyde-settings|" \
      $out/share/applications/hyde-settings.desktop

    # nixpkgs' kcm_sddm.desktop runs `systemsettings`, which is not installed,
    # so the app rejects it. Use kcmshell6 instead.
    cat > $out/share/applications/hyde-sddm.desktop <<'EOF'
    [Desktop Entry]
    Type=Application
    Name=Login screen
    Exec=kcmshell6 kcm_sddm
    Icon=preferences-system-login
    NoDisplay=true
    EOF

    substituteInPlace $out/lib/hyde/settings.py \
      --replace-fail '("kcm_sddm.desktop",)' '("hyde-sddm.desktop", "kcm_sddm.desktop")'
    runHook postInstall
  '';

  postFixup = ''
    makeWrapper $out/lib/hyde/settings.py $out/bin/hyde-settings \
      "''${gappsWrapperArgs[@]}" \
      --prefix PATH : ${lib.makeBinPath [ kdePackages.kcmutils ]} \
      --run 'export PATH="$HOME/.local/bin:$PATH"' \
      --run 'export HYDE_SCRIPTS_PATH="$HOME/.local/lib/hyde''${HYDE_SCRIPTS_PATH:+:$HYDE_SCRIPTS_PATH}"'
  '';

  meta = {
    description = "HyDE settings: system tools and appearance in one GTK app";
    homepage = "https://github.com/HyDE-Project/settings-gtk";
    license = lib.licenses.gpl3Only;
    mainProgram = "hyde-settings";
    platforms = lib.platforms.linux;
  };
}
