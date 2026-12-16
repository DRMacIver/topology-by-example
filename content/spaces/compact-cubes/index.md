---
name: One-point compactification of disjoint finite cubes
aliases:
- Alexandroff compactification of disjoint cubes
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.CompactCubes
  module: TopologyByExample.Spaces.General.Bundle13
forms:
  subject: the one-point compactification of disjoint finite cubes
---
## Definition

Form the [one-point compactification](../../operators/one-point-compactification.md) $\bigl(\bigsqcup_{n=1}^{\infty} [0, 1]^n\bigr)^*$ of the [disjoint union of finite cubes](../disjoint-cubes/index.md).

## Description

This compact metrizable space is [countable-dimensional](../../properties/countable-dimensional.md) yet not [finite-dimensional](../../properties/finite-dimensional.md), providing a compact Polish witness separating countable-dimensionality from finite-dimensionality.
