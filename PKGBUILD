pkgname=filya
pkgver=0.5.0
pkgrel=1
pkgdesc="Customizable Linux desktop appearance center"
arch=('x86_64' 'aarch64')
url="https://github.com/USERNAME/FILYA"
license=('MIT')
depends=('qt6-base' 'qt6-declarative')
makedepends=('cmake' 'ninja')
source=()
sha256sums=()

build() {
  cmake -S "$startdir" -B "$srcdir/build" -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr
  cmake --build "$srcdir/build"
}
package() {
  DESTDIR="$pkgdir" cmake --install "$srcdir/build"
}
