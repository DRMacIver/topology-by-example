---
name: 'Rigid Bernstein set in a copy of the real line'
family: bernstein-colors
hypothesis: [line, rigid]
hypothesis_phrase: '$V$ is homeomorphic to $\mathbb R$ and $X$ is rigid'
witness:
  V: 'ℝ'
  A: 'TopologyByExample.CDHBernstein.fixed ℝ'
witness_proofs:
  line: '⟨Homeomorph.refl ℝ⟩'
  rigid: 'TopologyByExample.CDHBernstein.fixed_rigid ℝ'
example: 'a rigid Bernstein set in the real line'
example_name: 'a rigid Bernstein set in the line'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.CDHBernsteinStudy
forms:
  subject: 'a rigid Bernstein set in a copy of the real line'
---
## Definition

Let $V$ be a nontrivial separable real Banach space homeomorphic to $\mathbb R$.
Take [a Bernstein set](../../families/bernstein-colors/index.md) $X$ in $V$
whose only self-homeomorphism is the identity. Take for example one part
of the [rigid partition](../../families/bernstein-colors/results/rigid-partition.md)
of the real line.

## Description

This [crowded](../../families/bernstein-colors/values/has-isolated-point.md)
[Baire](../../families/bernstein-colors/values/baire.md) subspace of the line
is [second countable](../../families/bernstein-colors/values/second-countable.md),
hence separable. Its [size](../../families/bernstein-colors/values/cardinality-c.md)
and rigidity [rule out countable dense homogeneity](../../theorems/cdh-rigid-separable-implies-subsingleton.md).
