dpkg-buildpackage() {
  J="-j$(nproc)"

  while getopts ":j" opt; do
    case "$opt" in
      j) unset J ;;
    esac
  done

  wrap-build dpkg-buildpackage $J "$@"
  unset J
  kitty-notify build of $(pwd) finished
}

build-source() {
  dpkg-buildpackage --changes-option=-S "$@"
}

gbp-build-source() {
  J="-j$(nproc)"

  while getopts ":j" opt; do
    case "$opt" in
      j) unset J ;;
    esac
  done

  wrap-build gbp buildpackage $J "$@"
  unset J
  kitty-notify build of $(pwd) finished
}
