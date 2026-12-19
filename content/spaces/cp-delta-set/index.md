---
name: Pointwise function space on a δ-set without the γ property
requires: [ch]
construction:
  operator: pointwise-function-space
  args: [delta-set, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace (TopologyByExample.DeltaExample.DeltaSet required_pos_ch) ℝ
  module: TopologyByExample.Spaces.DeltaSet
forms:
  subject: the pointwise function space on the δ-set without the γ property
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take the
[δ-set $D$ without the γ property](../delta-set/index.md).
The points of $C_p(D)$ are the continuous real functions on $D$.
A basic neighbourhood of $f$ restricts the values of a function at
finitely many points of $D$ to prescribed open intervals about the
corresponding values of $f$.

## Description

The space has the [Pytkeev property](pytkeev.md) but
[fails to be Fréchet–Urysohn](frechet-urysohn.md). Thus a countable
family of infinite subsets of a set $A$, one contained in each
neighbourhood of an external closure point, need not give a
sequence in $A$ converging to that point.
