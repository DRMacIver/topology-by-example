---
name: 'Rigid Bernstein set in dimension greater than one'
family: bernstein-colors
hypothesis: [higher, rigid]
hypothesis_phrase: 'the real dimension of $V$ is greater than one and $X$ is rigid'
witness:
  V: '(ℝ × ℝ)'
  A: 'TopologyByExample.CDHBernstein.fixed (ℝ × ℝ)'
witness_proofs:
  higher: 'TopologyByExample.CDHBernstein.higher_plane'
  rigid: 'TopologyByExample.CDHBernstein.fixed_rigid (ℝ × ℝ)'
example: 'a rigid Bernstein set in the real plane'
example_name: 'a rigid Bernstein set in the plane'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.CDHBernsteinStudy
forms:
  subject: 'a rigid Bernstein set in dimension greater than one'
---
## Definition

Let $V$ be a nontrivial separable real Banach space of dimension greater than one.
Take [a Bernstein set](../../families/bernstein-colors/index.md) $X$ in $V$
whose only self-homeomorphism is the identity. Take for example one part
of the [rigid partition](../../families/bernstein-colors/results/rigid-partition.md)
of the real plane.

## Description

Each [open ball](../../families/bernstein-colors/results/balls.md) in $X$
is connected. The whole space has
[no countable dispersion set](../../families/bernstein-colors/values/has-countable-dispersion-set.md).
Yet [every path is constant](../../theorems/punctiform-implies-totally-path-disconnected.md)
by [punctiformity](../../families/bernstein-colors/values/punctiform.md).
