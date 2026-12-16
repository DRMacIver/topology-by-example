---
name: 'Interval $[-1, 1]$ with absorbing tails'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntervalAbsorbingTails
  module: TopologyByExample.Spaces.IntervalWithAbsorbingTails
forms:
  subject: 'the interval $[-1, 1]$ with absorbing tails'
---
## Definition

The underlying set is the closed interval $[-1, 1]$. For each $n \in \mathbb{N}$, set $p_n = 3^{-(n+1)}$ and $m_n = 2 \cdot 3^{-(n+1)}$. A subset $U \subseteq [-1, 1]$ is open if it is open in the Euclidean subspace topology on $[-1, 1]$ and, for every $n \in \mathbb{N}$ with $m_n \in U$, there exists $\delta > 0$ such that $(p_n, p_n + \delta) \subseteq U$.

This family is a topology coarser than the Euclidean topology: arbitrary unions preserve the absorption condition through a witnessing member, and finite intersections preserve it by taking the minimum of the corresponding $\delta$.

## Description

The space is [semi-Hausdorff](semi-hausdorff.md), [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), hence [T₁](../../theorems/semi-hausdorff-implies-t1.md). It is [not arc connected](arc-connected.md) and [not locally arc connected](locally-arc-connected.md), and therefore [not Hausdorff](../../theorems/injectively-path-connected-t2-implies-arc-connected.md).
