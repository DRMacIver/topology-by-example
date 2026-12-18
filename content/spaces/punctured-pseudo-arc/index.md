---
name: "Punctured pseudo-arc"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedPseudoArc
  module: TopologyByExample.Spaces.LocallyCompactPolishWave2
forms:
  subject: "the punctured pseudo-arc"
---
## Definition
The **punctured pseudo-arc** is the open subspace $P \setminus \{p\}$ obtained by deleting a non-cut point $p$ from the [pseudo-arc](../pseudo-arc/index.md) $P$ (which exists by Whyburn's non-cut-point theorem for nontrivial compact Hausdorff connected spaces).

## Description
It is a [non-compact](compact.md), [locally compact](locally-compact.md), [completely metrizable](completely-metrizable.md), [connected](connected.md) space that is [totally path disconnected](totally-path-disconnected.md) and has [no countable dispersion set](has-countable-dispersion-set.md).
