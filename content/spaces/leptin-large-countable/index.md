---
name: 'Countably infinite powers of a Leptin group on $2^{\mathfrak c}$ columns'
family: leptin-powers
hypothesis: [large, infinite]
hypothesis_phrase: '$I$ has size $2^{\mathfrak c}$ and $J$ is countably infinite'
witness:
  I: TopologyByExample.Leptin.Large
  J: ℕ
witness_proofs:
  large: TopologyByExample.Leptin.two_c
example: '$I=\mathcal P(\mathbb R)$ and $J=\mathbb N$'
example_name: 'the countable-row power on the subsets of the real line'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.LeptinExamples
forms:
  subject: 'a countably infinite power of a Leptin group with $2^{\mathfrak c}$ columns'
---
## Definition

Take a [Leptin power](../../families/leptin-powers/index.md)
$H_I^J$ with $2^{\mathfrak c}$ columns and countably infinitely many
rows. For example, take $I=\mathcal P(\mathbb R)$ and $J=\mathbb N$.

## Description

These powers have [density $2^{\mathfrak c}$](../../families/leptin-powers/values/large-density.md),
although [tightness and cellularity](../../families/leptin-powers/results/tightness-cellularity.md)
are both $\aleph_1$. The [bidual topology](../../families/leptin-powers/results/convergence.md)
is that of a countable product of discrete groups.
