---
name: Metric suspension of continuum many points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformSpikes.Space (ℝ × Bool) true
  module: TopologyByExample.Spaces.UniformSpikesExamples
forms:
  subject: the metric suspension of continuum many points
---
## Definition

Write $J=\mathbb R\times\{0,1\}$ and give $[0,1]^J$ the supremum
metric. Let $e_j$ be the indicator function of $\{j\}$. Put
$w(t)=\min(t,1-t)$. Take the subspace of $[0,1]\times[0,1]^J$ formed
by the points
$$
 a_j(t)=(t,w(t)e_j),\qquad j\in J,\quad 0\le t\le 1.
$$
Call the image of $a_j$ an *arm* and $t$ the *height* of $a_j(t)$.
All arms meet in two *poles*, at heights $0$ and $1$.

## Description

This [connected](connected.md) [metrizable](metrizable.md) space has
[finitely many homeomorphism orbits](finitely-many-orbits.md), but
[inversion is discontinuous in the compact-open topology](compact-open-homeo-group.md).
