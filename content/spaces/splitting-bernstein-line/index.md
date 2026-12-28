---
name: 'Bernstein rational subspace splitting eligible relations in a copy of the real line'
family: bernstein-colors
hypothesis: [line, additive, rational, splits]
hypothesis_phrase: '$V$ is homeomorphic to $\mathbb R$ and $X$ is a Bernstein rational subspace splitting eligible closed relations'
witness:
  V: 'ℝ'
  A: 'TopologyByExample.BernsteinGroup.unmatched ℝ'
witness_proofs:
  line: '⟨Homeomorph.refl ℝ⟩'
  additive: 'TopologyByExample.BernsteinGroup.unmatched_additive ℝ'
  rational: 'TopologyByExample.BernsteinGroup.unmatched_rational ℝ'
  splits: 'TopologyByExample.BernsteinGroup.unmatched_splits ℝ'
example: 'a Bernstein rational subspace splitting eligible closed relations in the real line'
example_name: 'a splitting Bernstein rational subspace in the real line'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.BernsteinGroupRational
forms:
  subject: 'a Bernstein rational subspace splitting eligible closed relations in a copy of the real line'
---
## Definition

Let $V$ be a nontrivial separable real Banach space homeomorphic to $\mathbb R$.
Take a [Bernstein set](../../families/bernstein-colors/index.md) $X\subseteq V$
which is a rational vector subspace and splits every eligible closed
relation, with the subspace topology. For example, apply the
[subgroup construction](../../families/bernstein-colors/results/splitting-group.md)
to the real line.

## Description

The subgroup is [Baire](../../families/bernstein-colors/values/baire.md)
and [bihomogeneous](../../theorems/admits-topological-group-structure-implies-bihomogeneous.md)
by its [group structure](../../families/bernstein-colors/values/admits-topological-group-structure.md).
Its [failure of countable dense homogeneity](../../families/bernstein-colors/values/not-cdh.md)
is witnessed by [separated dense sets](../../families/bernstein-colors/results/separated-dense.md).
