pkgname=zeromouse-cursor-theme
pkgver="$(tr -d '\r\n' < "$startdir/VERSION")"
pkgrel=1
pkgdesc='High-visibility neon XCursor theme for people with low vision'
arch=('any')
license=('AGPL-3.0-or-later')
depends=()
options=('!strip')

package() {
  install -dm755 "$pkgdir/usr/share/icons/ZeroMouse"
  cp -a "$startdir/zeromouse/." "$pkgdir/usr/share/icons/ZeroMouse/"
  install -Dm644 "$startdir/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
  install -Dm755 "$startdir/scripts/configure-user-cursors.sh" "$pkgdir/usr/share/zeromouse/configure-user-cursors.sh"
}
