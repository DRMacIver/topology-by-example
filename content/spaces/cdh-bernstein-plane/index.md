---
name: 'Bernstein set admitting ambient matches in dimension greater than one'
family: bernstein-colors
requires: [ch]
hypothesis: [higher, matched]
hypothesis_phrase: 'the real dimension of $V$ is greater than one and $X$ admits ambient matches'
witness:
  V: '(ℝ × ℝ)'
  A: 'TopologyByExample.CDHBernstein.flexible (ℝ × ℝ) required_pos_ch'
witness_proofs:
  higher: 'TopologyByExample.CDHBernstein.higher_plane'
  matched: 'TopologyByExample.CDHBernstein.flexible_matched (ℝ × ℝ) required_pos_ch'
example: 'a Bernstein set admitting ambient matches in the real plane'
example_name: 'a countable dense homogeneous Bernstein set in the plane'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.CDHBernsteinStudy
forms:
  subject: 'a Bernstein set admitting ambient matches in dimension greater than one'
---
## Definition

Let $V$ be a nontrivial separable real Banach space of dimension greater than one.
Take [a Bernstein set](../../families/bernstein-colors/index.md) $X$ in $V$
that admits ambient matches. Under [CH](../../axioms/ch.md), take for example one part
of the [partition with ambient matches](../../families/bernstein-colors/results/ambient-partition.md)
of the real plane.

## Description

The space is [connected](../../families/bernstein-colors/values/connected.md),
[second countable](../../families/bernstein-colors/values/second-countable.md)
and hence separable. It is
[countable dense homogeneous](../../families/bernstein-colors/values/countable-dense-homogeneous.md)
and has [no cut points](../../families/bernstein-colors/values/has-cut-point.md).
Since $X$ is [nonempty](../../families/bernstein-colors/values/nondegenerate.md),
it follows that [any ordered pair of distinct points can be sent to any other](../../theorems/connected-separable-cdh-not-cut-point-space-implies-strongly-2-homogeneous.md)
by a homeomorphism of $X$.
