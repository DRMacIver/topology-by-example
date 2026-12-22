---
name: "Countably many copies of βℝ_d glued along ℝ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CompactSheets.instNonemptyReal
lean:
  type: TopologyByExample.CompactSheets.SpaceReal
  module: TopologyByExample.Spaces.CompactSheets
forms:
  subject: countably many copies of $\beta\mathbb{R}_d$ glued along $\mathbb{R}$
---
## Definition

Take countably many copies of the Stone–Čech compactification of the discrete space $\mathbb{R}$ and identify the corresponding principal ultrafilters across all copies. A subset is open if its preimage on every sheet is open.

## Description

The space is [locally compact](locally-compact.md), [$\sigma$-compact](sigma-compact.md), [sequentially discrete](sequentially-discrete.md), and [totally disconnected](totally-disconnected.md), yet [not countably metacompact](countably-metacompact.md).
