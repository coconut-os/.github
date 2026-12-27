<p align="center">
  <a href="https://github.com/coconut-os/coconutOS">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/org-banner-dark.png">
      <img alt="coconutOS, a Rust microkernel: a hard shell for AI inference." src="assets/org-banner-light.png" width="100%">
    </picture>
  </a>
</p>

<p align="center">
  <a href="https://github.com/coconut-os/coconutOS">Kernel</a> &middot;
  <a href="https://github.com/coconut-os/coconutOS/blob/main/docs/vision.md">Story &amp; ethos</a> &middot;
  <a href="https://github.com/coconut-os/coconutOS/blob/main/docs/architecture.md">Architecture</a> &middot;
  <a href="https://github.com/coconut-os/coconutOS/releases">Releases</a> &middot;
  <a href="https://raskell.io/articles/what-comes-after-the-last-programming-language/">Essay</a>
</p>

---

### What keeps one model from reading another's memory on the same GPU?

On a mainstream stack, not much. The GPU driver runs in ring 0 and is hundreds of thousands of lines long. VRAM isn't zeroed between tenants by default. Nothing like `pledge` or `unveil` exists for GPU compute.

coconutOS is a capability-based microkernel, written in Rust from scratch, that makes GPU isolation a kernel primitive:

- **One shell per model.** Every workload runs in a shard with its own page tables, VRAM partition and capability set. Nothing is shared unless it was granted.
- **Drivers out of ring 0.** GPU drivers run as unprivileged shards. The supervisor is about 6K lines with no runtime dependencies.
- **No root.** Every resource is reached through a capability that can be granted, restricted and revoked. `pledge_gpu` and `unveil_vram` only ever take privileges away.
- **Hardened by default.** W^X everywhere, per-shard GPU ASLR, VRAM zeroed on free, register state cleared between shards.

It boots on x86-64 under UEFI and runs a transformer forward pass end to end inside an isolated shard. Today that happens in QEMU, against an emulated IOMMU and a GPU whose compute is simulated on the CPU. The isolation logic is real; real silicon comes next.

### Why a coconut

A coconut is three carpels fused into one hard shell. Each has an eye, and only one eye ever opens. The mark is that coconut: three shards, two sealed eyes, and one open eye for the capability that was granted.

### Where it stands

| Phase | Status |
|---|---|
| CPU microkernel: shards, IPC, capabilities, filesystem | Complete |
| GPU isolation: IOMMU, partitioning, DMA, pledge/unveil, ASLR | Complete |
| Inference stack: runtime, C FFI, llama2.c port, pipeline, profiling | Complete |
| Hardening and multi-vendor: ELF segments and syscall fuzzing done; external audit, NVIDIA, Apple, formal verification ahead | In progress |

### Try it

```bash
brew install qemu mtools llvm   # or: apt install qemu-system-x86 mtools ovmf clang lld
git clone https://github.com/coconut-os/coconutOS.git
cd coconutOS && ./scripts/qemu-run.sh
```

<p align="center">
  <a href="https://github.com/coconut-os/coconutOS#quick-start"><img alt="The end of a coconutOS boot in QEMU: 78 of 78 syscall tests pass and eight shards finish and are destroyed." src="assets/boot-session.png" width="760"></a>
</p>

### Repositories

| Repository | What it is |
|---|---|
| [`coconutOS`](https://github.com/coconut-os/coconutOS) | The microkernel, bootloader, GPU HAL, inference stack and tests |
| [`.github`](https://github.com/coconut-os/.github) | This page and the [brand kit](https://github.com/coconut-os/.github/tree/main/brand) |
| [`coconut-mklive`](https://github.com/coconut-os/coconut-mklive) | The tongue-in-cheek Linux live image it all started with (archived) |

### Ethos

Correct, minimal, readable, secure, in that order. No feature exists before the milestone that needs it. Failures are loud, and the README only claims what works today. coconutOS started as a joke [inspired by Richie Guix](https://www.youtube.com/watch?v=lE4UXdJSJM4); it kept the name, the coconut and the sense of humour.

ISC licensed.

---

<sub><em>"Breaks more often, just how I like it..."</em> — Richie Guix. The kernel prefers to break loudly.</sub>
