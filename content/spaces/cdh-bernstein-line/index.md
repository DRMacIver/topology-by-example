---
name: 'Bernstein set admitting ambient matches in a copy of the real line'
family: bernstein-colors
requires: [ch]
hypothesis: [line, matched]
hypothesis_phrase: '$V$ is homeomorphic to $\mathbb R$ and $X$ admits ambient matches'
witness:
  V: 'ℝ'
  A: 'TopologyByExample.CDHBernstein.flexible ℝ required_pos_ch'
witness_proofs:
  line: '⟨Homeomorph.refl ℝ⟩'
  matched: 'TopologyByExample.CDHBernstein.flexible_matched ℝ required_pos_ch'
example: 'a Bernstein set admitting ambient matches in the real line'
example_name: 'a countable dense homogeneous Bernstein set in the line'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.CDHBernsteinStudy
forms:
  subject: 'a Bernstein set admitting ambient matches in a copy of the real line'
---
## Definition

Let $V$ be a nontrivial separable real Banach space homeomorphic to $\mathbb R$.
Take [a Bernstein set](../../families/bernstein-colors/index.md) $X$ in $V$
that admits ambient matches. Under [CH](../../axioms/ch.md), take for example one part
of the [partition with ambient matches](../../families/bernstein-colors/results/ambient-partition.md)
of the real line.

## Description

The [ambient matches](../../families/bernstein-colors/values/countable-dense-homogeneous.md)
give countable dense homogeneity.
Every [closed subset](../../families/bernstein-colors/results/complete-baire.md)
of $X$ is Baire, yet $X$ is [not analytic](../../families/bernstein-colors/results/not-analytic.md).
