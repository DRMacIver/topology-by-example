---
name: Two-sphere with a cofinite copy of $\mathbb{N}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CofiniteNatTwoSphere.nontrivial}
lean:
  type: TopologyByExample.CofiniteNatTwoSphere
  module: TopologyByExample.Spaces.FrontierSpaces2
forms:
  subject: the two-sphere with a cofinite copy of $\mathbb{N}$
---
## Definition

Take the disjoint union $S^2 \sqcup \mathbb{N}$. A subset $U$ is open if and only if $U = \emptyset$, or $U \cap S^2$ is open in the standard topology on $S^2$ and $\mathbb{N} \setminus U$ is finite.

## Description

This space is [T₁](t1.md), [hyperconnected](hyperconnected.md), [extremally disconnected](extremally-disconnected.md) and [symmetrizable](symmetrizable.md), yet it is not [aspherical](aspherical.md).
