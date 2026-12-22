---
name: "Countable shared-peak crown"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SharedPeak.instNonemptyMany
lean:
  type: TopologyByExample.SharedPeak.Many
  module: TopologyByExample.Spaces.SharedPeak
forms:
  subject: the countable shared-peak crown
---
## Definition

Take the countable poset consisting of minimal elements $b_n$ and private maximal elements $\ell_n$ ($n \in \mathbb{N}$) with $b_n < \ell_n$, together with a single shared maximal element $p$ satisfying $b_n < p$ for all $n \in \mathbb{N}$, equipped with the upper-set topology.

## Description

The space is [countable](countable.md), [semiregular](semiregular.md), and [weakly locally compact](weakly-locally-compact.md), yet [not countably metacompact](countably-metacompact.md).
