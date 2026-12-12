<div align="center">
  <img src="https://i.imgur.com/k5tUT1V.png" alt="LineageOS" width="240" />
  <h2>LineageOS 14.1</h2>
  <h3>Samsung Galaxy J3 (2016)</h3>
  <p align="center">
  <code>Android 7.1.2</code> &bull;
  <code>Linux 3.10.65</code> &bull;
  <code>SELinux Enforcing</code>
</p>
</div>

### Source Repositories (`lineage-14.1`)

| Component | Repository |
| :--- | :--- |
| Kernel Source (GPLv2) | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g) |
| Device Tree (SM-J320H) | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g) |
| Common Device Tree | [ReQoRB/android_device_samsung_sharkls-common](https://github.com/ReQoRB/android_device_samsung_sharkls-common) |
| Vendor Blobs (SM-J320H) | [ReQoRB/android_vendor_samsung_j3x3g](https://github.com/ReQoRB/android_vendor_samsung_j3x3g) |
| Common Vendor Blobs | [djeman/android_vendor_samsung_common](https://github.com/djeman/android_vendor_samsung_common) |
| Spreadtrum HALs & Modules | [ReQoRB/android_vendor_sprd](https://github.com/ReQoRB/android_vendor_sprd) |
| Prebuilt WebView | [ReQoRB/android_external_chromium-webview_prebuilt_arm](https://github.com/ReQoRB/android_external_chromium-webview_prebuilt_arm) |
| Manifest & Patches | [local_manifests/j3x3g.xml](local_manifests/j3x3g.xml) • [patches/](patches) • [apply-patches.sh](apply-patches.sh) |

### Reproducing the Build

```bash
mkdir -p ~/lineage && cd ~/lineage
repo init -u https://github.com/LineageOS/android.git -b cm-14.1 --git-lfs

mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/ReQoRB/lineage-14.1-j3x3g/main/local_manifests/j3x3g.xml \
  -o .repo/local_manifests/j3x3g.xml
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags

git clone https://github.com/ReQoRB/lineage-14.1-j3x3g.git /tmp/lineage-14.1-j3x3g
/tmp/lineage-14.1-j3x3g/apply-patches.sh "$PWD"

source build/envsetup.sh
lunch lineage_j3x3g-userdebug
mka bacon
```
