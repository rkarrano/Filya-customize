
# Maintainer: rkarrano <rkarzano at mail dot ru>

pkgname=filya
pkgver=0.5.0
pkgrel=1
pkgdesc="Customizable Linux desktop appearance center"
arch=('x86_64')
url="https://github.com/rkarrano/Filya-customize"
license=('MIT')
depends=('qt6-base' 'qt6-declarative')
makedepends=('cmake' 'ninja')
source=("$pkgname-$pkgver.tar.gz::https://github.com/rkarrano/Filya-customize/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('SKIP')

build() {
    cd "$srcdir/Filya-customize-$pkgver"
    cmake -S . -B build -G Ninja \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/usr
    cmake --build build
}

package() {
    cd "$srcdir/Filya-customize-$pkgver"
    DESTDIR="$pkgdir" cmake --install build
    install -Dm644 LICENSE \
        "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}