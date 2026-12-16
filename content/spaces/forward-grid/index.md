---
name: Kannan grid with the forward topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ForwardGrid.Forward
  module: TopologyByExample.Spaces.General.Bundle28
forms:
  subject: the Kannan grid with the forward topology
---
## Definition

Take the underlying set of the [integer grid of Kannan–Rajagopalan–Hart spaces](../kannan-grid/index.md).
For $d\in\mathbb Z$ let $T_d$ translate the copy indexed by $(i,j)$ to
the copy indexed by $(i+d,j)$, preserving the position in the
[Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md) $K$.

Use as a basis the open sets $V$ of the original grid satisfying
$$
T_{n!}(V)\subseteq V\quad\text{for all sufficiently large }n.
$$
This condition holds for the whole space and is preserved by finite
intersections.

## Description

The coarser topology is [Hausdorff](t2.md) and still admits only
[countably many continuous self-maps](countable-endomorphisms.md).
In the compact-open topology the translations $T_{n!}$
[converge to the identity](results/translations.md), but
[inversion is discontinuous](compact-open-homeo-group.md).
