---
name: "Five-point shared-peak crown"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SharedPeak.instNonemptyTwo
lean:
  type: TopologyByExample.SharedPeak.Two
  module: TopologyByExample.Spaces.SharedPeak
forms:
  subject: the five-point shared-peak crown
---
## Definition

Take the five-element poset consisting of two minimal elements $b_0, b_1$, two private maximal elements $\ell_0, \ell_1$ with $b_i < \ell_i$, and one shared maximal element $p$ above both $b_0$ and $b_1$, equipped with the upper-set topology.

## Description

The space is [finite](finite.md) and [semiregular](semiregular.md), yet [not normal](normal.md).
