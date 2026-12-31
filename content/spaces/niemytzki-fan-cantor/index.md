---
name: Knaster–Kuratowski fan with Cantor axis in the Niemytzki plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NiemytzkiFanCantor.Space
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the Knaster–Kuratowski fan with Cantor axis inside the Niemytzki plane
---
## Definition

Inside the [Niemytzki plane](../niemytzki-plane/index.md) (the closed upper half-plane with Euclidean neighbourhoods in the open upper half-plane and tangent-disc neighbourhoods at points of the $x$-axis), take the subspace $X$ consisting of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) with apex $p = (\tfrac{1}{2}, \tfrac{1}{2})$ together with the entire middle-thirds Cantor set $C \times \{0\}$ on the $x$-axis.

## Description

This space is [Tychonoff](tychonoff-space.md), [locally pseudometrizable](locally-pseudometrizable.md), and [separable](separable.md), has a [dispersion point](dispersion-free.md), and is [not cosmic](cosmic.md).