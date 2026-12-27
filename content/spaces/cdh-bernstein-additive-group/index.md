---
name: 'Bernstein subgroup admitting ambient matches in a copy of the real line'
family: bernstein-colors
requires: [ch]
hypothesis: [line, additive, matched]
hypothesis_phrase: '$V$ is homeomorphic to $\mathbb R$ and $X$ is a Bernstein subgroup admitting ambient matches'
witness:
  V: 'ℝ'
  A: 'TopologyByExample.BernsteinGroup.analyticGroup required_pos_ch'
witness_proofs:
  line: '⟨Homeomorph.refl ℝ⟩'
  additive: 'TopologyByExample.BernsteinGroup.analyticGroup_additive required_pos_ch'
  matched: 'TopologyByExample.BernsteinGroup.analyticGroup_matched required_pos_ch'
example: 'a Bernstein subgroup admitting ambient matches in the real line'
example_name: 'a countable dense homogeneous Bernstein subgroup in the real line'
order: 7
construction: base
lean:
  module: TopologyByExample.Spaces.BernsteinGroupRational
forms:
  subject: 'a Bernstein subgroup admitting ambient matches in a copy of the real line'
---
## Definition

Let $V$ be a nontrivial separable real Banach space homeomorphic to $\mathbb R$.
Take a [Bernstein set](../../families/bernstein-colors/index.md) $X\subseteq V$
which is an additive subgroup and admits ambient matches, with the subspace
topology. Under [CH](../../axioms/ch.md) one example is the subgroup
of the real line with [analytic matches](../../families/bernstein-colors/results/analytic-group.md).

## Description

This [topological group](../../families/bernstein-colors/values/admits-topological-group-structure.md)
is [countable dense homogeneous](../../families/bernstein-colors/values/countable-dense-homogeneous.md).
Every [closed subspace is Baire](../../families/bernstein-colors/results/complete-baire.md),
yet there is [no copy of Cantor space](../../families/bernstein-colors/results/no-cantor.md).
