---
name: Hilbert cube with an attached interval
aliases:
- Hilbert cube with tail
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.HilbertCubeWithTail.nontrivial
  lean_proof: (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
- condition: nontrivial
  status: lean
  lean: TopologyByExample.HilbertCubeWithTail.nontrivial
lean:
  type: TopologyByExample.HilbertCubeWithTail
  module: TopologyByExample.Theorems.PolishSpacesCDHAndTail
forms:
  subject: the Hilbert cube with an attached interval
---
## Definition

Form the closed subspace $X = \{(t, x) \in [0, 1] \times [0, 1]^{\mathbb{N}} : t = 0 \text{ or } x = 0\}$, obtained by attaching a closed unit interval $[0, 1]$ to the [Hilbert cube](../hilbert-cube/index.md) $[0, 1]^{\mathbb{N}}$ at the origin $(0, 0)$.

## Description

This compact, connected, locally connected, contractible Polish space has the [fixed-point property](../../properties/fixed-point-property.md) and fails to be [weakly infinite-dimensional](../../properties/weakly-infinite-dimensional.md). Unlike the Hilbert cube itself, the attached tail breaks homogeneity: the points $(t, 0)$ with $0 \le t < 1$ are the sole cut points of the space, fixing the free endpoint $(1, 0)$ under every autohomeomorphism and thereby ruling out both homogeneity and countable dense homogeneity.
