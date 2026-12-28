---
name: Continuum power of the Katětov extension of the joined Golomb sheets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.KatetovGolombPower.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.KatetovGolombPower.nontrivial}
lean:
  type: TopologyByExample.KatetovGolombPower.Space
  module: TopologyByExample.Spaces.KatetovGolombPower
forms:
  subject: the continuum power of the Katětov extension of the joined Golomb sheets
---
## Definition

Let $K$ be the
[Katětov extension of the joined Golomb sheets](../katetov-golomb-sheets/index.md).
Take the power $K^{\mathcal P(\mathbb N)}$ with the product topology.

## Description

This [superconnected](superconnected.md) [H-closed](h-closed.md)
space [contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
It [fails to be strongly star-Lindelöf](strongly-star-lindelof.md).
