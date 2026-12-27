---
name: 'Finite powers of a Leptin group on $2^{\mathfrak c}$ columns'
family: leptin-powers
hypothesis: [large, finite]
hypothesis_phrase: '$I$ has size $2^{\mathfrak c}$ and $J$ is finite'
witness:
  I: TopologyByExample.Leptin.Large
  J: Unit
witness_proofs:
  large: TopologyByExample.Leptin.two_c
example: '$I=\mathcal P(\mathbb R)$ and $J$ a singleton'
example_name: 'the one-row power on the subsets of the real line'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.LeptinExamples
forms:
  subject: 'a finite power of a Leptin group with $2^{\mathfrak c}$ columns'
---
## Definition

Take a [Leptin power](../../families/leptin-powers/index.md)
$H_I^J$ with $2^{\mathfrak c}$ columns and a nonzero finite number of
rows. For example, take $I=\mathcal P(\mathbb R)$ and $J$ a singleton.

## Description

These are [P-spaces](../../families/leptin-powers/values/finite-p.md)
and [ultraparacompact](../../families/leptin-powers/values/ultraparacompact.md).
They [fail complete normality](../../families/leptin-powers/values/large-normal.md)
already by an obstruction in a single row.
