---
name: Disjoint union of finite cubes
aliases:
- sum of finite-dimensional cubes
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.DisjointCubes
  module: TopologyByExample.Spaces.General.Bundle13
forms:
  subject: the disjoint union of finite cubes
---
## Definition

Take the topological disjoint union $\bigsqcup_{n=1}^{\infty} [0, 1]^n$ of all positive-dimensional finite cubes.

## Description

This locally compact, locally connected, non-compact Polish space is [countable-dimensional](../../properties/countable-dimensional.md) yet not [finite-dimensional](../../properties/finite-dimensional.md), separating countable-dimensionality from finite-dimensionality among locally compact Polish spaces.
