---
name: "Countably many copies of βℕ glued along ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CompactSheets.instNonemptyNat
lean:
  type: TopologyByExample.CompactSheets.SpaceNat
  module: TopologyByExample.Spaces.CompactSheets
forms:
  subject: countably many copies of $\beta\mathbb{N}$ glued along $\mathbb{N}$
---
## Definition

Take countably many disjoint copies of the Stone–Čech compactification $\beta\mathbb{N}$ and identify the corresponding principal ultrafilters across all copies, so that $\mathbb{N}$ forms a shared open discrete dense subset while every free ultrafilter has countably many distinct copies, one on each sheet. A subset is open if its preimage on every sheet is open in $\beta\mathbb{N}$.

## Description

Each sheet embeds as a compact open copy of $\beta\mathbb{N}$, making the space [locally compact](locally-compact.md), [$\sigma$-compact](sigma-compact.md), [totally disconnected](totally-disconnected.md), [sequentially discrete](sequentially-discrete.md), and of [weight at most $\mathfrak{c}$](weight-at-most-c.md), yet [not locally relatively compact](locally-relatively-compact.md) and [not KC](kc-space.md).
