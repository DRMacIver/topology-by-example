---
name: 'Bernstein rational subspace splitting eligible relations in dimension greater than one'
family: bernstein-colors
hypothesis: [higher, additive, rational, splits]
hypothesis_phrase: 'the real dimension of $V$ is greater than one and $X$ is a Bernstein rational subspace splitting eligible closed relations'
witness:
  V: '(ℝ × ℝ)'
  A: 'TopologyByExample.BernsteinGroup.unmatched (ℝ × ℝ)'
witness_proofs:
  higher: 'TopologyByExample.CDHBernstein.higher_plane'
  additive: 'TopologyByExample.BernsteinGroup.unmatched_additive (ℝ × ℝ)'
  rational: 'TopologyByExample.BernsteinGroup.unmatched_rational (ℝ × ℝ)'
  splits: 'TopologyByExample.BernsteinGroup.unmatched_splits (ℝ × ℝ)'
example: 'a Bernstein rational subspace splitting eligible closed relations in the real plane'
example_name: 'a splitting Bernstein rational subspace in the real plane'
order: 6
construction: base
lean:
  module: TopologyByExample.Spaces.BernsteinGroupRational
forms:
  subject: 'a Bernstein rational subspace splitting eligible closed relations in dimension greater than one'
---
## Definition

Let $V$ be a nontrivial separable real Banach space of dimension greater than one.
Take a [Bernstein set](../../families/bernstein-colors/index.md) $X\subseteq V$
which is a rational vector subspace and splits every eligible closed
relation, with the subspace topology. For example, apply the
[subgroup construction](../../families/bernstein-colors/results/splitting-group.md)
to the real plane.

## Description

Every self-homeomorphism is [a translation composed with a nonzero
rational dilation](../../families/bernstein-colors/results/classification.md).
The group operations on these maps are
[continuous in the compact-open topology](../../families/bernstein-colors/values/compact-open-homeo-group.md).
The space is [σ-connected](../../families/bernstein-colors/values/sigma-connected.md)
and [fails strong 2-homogeneity](../../families/bernstein-colors/values/strongly-2-homogeneous.md).
