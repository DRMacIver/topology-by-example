---
name: Pointwise function space on a Michael tower
requires: [ch]
construction:
  operator: pointwise-function-space
  args: [michael-sparse-tower, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace (TopologyByExample.MichaelTower.Full required_pos_ch) ℝ
  module: TopologyByExample.Spaces.TowerFirstHits
forms:
  subject: the pointwise function space on a Michael tower
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Let $M$ be the [Michael modification of a sparse tower](../michael-sparse-tower/index.md).
Give the continuous functions $M\to\mathbb R$ the topology of
pointwise convergence, as a subspace of $\mathbb R^M$.

## Description

Since $M$ is a [γ-space](../michael-sparse-tower/gamma-space.md)
and the real line is [developable](../real-line/index.md),
$C_p(M)$ is [strictly Fréchet–Urysohn](../../theorems/pointwise-developable-selection.md).
Even so, sequences converging to zero can fail to admit a common
convergent set containing almost all terms of each of infinitely
many of the sequences. In particular $C_p(M)$
[fails $\alpha_{1.5}$](alpha-1-5.md) and hence
[fails $\alpha_1$](../../theorems/alpha-1-implies-alpha-1-5.md).
