<div align="center">
  <img src="https://i.imgur.com/k5tUT1V.png" alt="LineageOS Logo" width="300" />
  <h1>LineageOS 14.1</h1>
  <p><strong>Samsung Galaxy J3 (2016) — SM-J320H (<code>j3x3g</code>)</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Android-7.1.2_Nougat-167C80?style=for-the-badge&logo=android&logoColor=white" alt="Android 7.1.2" />
    <img src="https://img.shields.io/badge/Kernel-Linux_3.10.65-167C80?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.10.65" />
    <img src="https://img.shields.io/badge/SELinux-Enforcing-2EA043?style=for-the-badge" alt="SELinux Enforcing" />
  </p>
</div>

---

### Device & Build Overview

| Parameter | Specification |
| :--- | :--- |
| **Device** | Samsung Galaxy J3 (2016) (`SM-J320H`) |
| **Codename** | `j3x3g` |
| **Platform** | Spreadtrum SharkLS (`sprd`) |
| **LineageOS Version** | `cm-14.1` (Android 7.1.2) |
| **Kernel Version** | Linux `3.10.65` (GPLv2) |
| **SELinux Status** | Enforcing |

---

### Source Repositories (`lineage-14.1`)

| Component | Repository | Description |
| :--- | :--- | :--- |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g) | Linux 3.10.65 kernel source for `j3x3g` |
| **Device Tree** | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g) | Device-specific configuration (`SM-J320H`) |
| **Common Device Tree** | [ReQoRB/android_device_samsung_sharkls-common](https://github.com/ReQoRB/android_device_samsung_sharkls-common) | Shared Spreadtrum SharkLS platform tree |
| **Vendor Blobs** | [ReQoRB/android_vendor_samsung_j3x3g](https://github.com/ReQoRB/android_vendor_samsung_j3x3g) | Proprietary device binaries (`SM-J320H`) |
| **Common Vendor Blobs** | [djeman/android_vendor_samsung_common](https://github.com/djeman/android_vendor_samsung_common) | Shared Samsung proprietary vendor files |
| **Spreadtrum HALs & Modules** | [ReQoRB/android_vendor_sprd](https://github.com/ReQoRB/android_vendor_sprd) | Spreadtrum hardware abstraction layers |
| **Manifest & Patches** | [local_manifests/j3x3g.xml](local_manifests/j3x3g.xml) • [patches/](patches) • [apply-patches.sh](apply-patches.sh) | Local manifest and required source patches |

---

### Build Instructions

#### 1. Initialize LineageOS Source
```bash
mkdir -p ~/lineage && cd ~/lineage
repo init -u [https://github.com/LineageOS/android.git](https://github.com/LineageOS/android.git) -b cm-14.1 --git-lfs
```

#### 2. Configure Local Manifest & Sync Repositories
```bash
mkdir -p .repo/local_manifests
curl -fsSL [https://raw.githubusercontent.com/ReQoRB/lineage-14.1-j3x3g/main/local_manifests/j3x3g.xml](https://raw.githubusercontent.com/ReQoRB/lineage-14.1-j3x3g/main/local_manifests/j3x3g.xml) \
  -o .repo/local_manifests/j3x3g.xml
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

#### 3. Apply Required Source Patches
```bash
git clone [https://github.com/ReQoRB/lineage-14.1-j3x3g.git](https://github.com/ReQoRB/lineage-14.1-j3x3g.git) /tmp/lineage-14.1-j3x3g
/tmp/lineage-14.1-j3x3g/apply-patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
lunch lineage_j3x3g-userdebug
mka bacon
```

---
