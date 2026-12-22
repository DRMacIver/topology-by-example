---
name: "Finite-support extension of the discrete reals"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.DiscreteSupportExamples.instNontrivialReals
lean:
  type: TopologyByExample.DiscreteSupportExamples.RealsSpace
  module: TopologyByExample.Spaces.DiscreteSupportExamples
forms:
  subject: the finite-support extension of the discrete reals
---
## Definition

Take the set $\mathbb{R}$ equipped with the discrete topology and form its finite-support extension.

## Description

The space has [cardinality $\mathfrak{c}$](cardinality-c.md) and is [ultraconnected](ultraconnected.md), [semiregular](semiregular.md), and [anticompact](anticompact.md).
