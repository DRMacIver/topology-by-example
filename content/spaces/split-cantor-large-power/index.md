---
name: 'Power of a split Cantor compactum on at least $2^{\mathfrak c}$ coordinates'
family: split-cantor-powers
hypothesis: [large]
order: 7
witness:
  A: TopologyByExample.SplitPower.minimal
  I: Set ℝ
witness_proofs:
  large: 'TopologyByExample.SplitPower.large_index'
example: '$A(Y_1)^{\mathcal P(\mathbb R)}$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'a power of a split Cantor compactum on at least $2^{\mathfrak c}$ coordinates'
---
## Definition

Take the product of at least $2^{\mathfrak c}$ copies of a
[split Cantor compactum](../../families/split-cantor-powers/index.md). For example, index the
copies of $A(Y_1)$ by all subsets of the real line, with
[the chosen splitting set](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

The power [contains a copy of $\beta\mathbb N$](../../families/split-cantor-powers/results/beta.md)
and [has more than $2^{\mathfrak c}$ points](../../families/split-cantor-powers/values/not-cardinality-at-most-2-to-c.md).
It is [nonseparable](../../families/split-cantor-powers/values/not-separable.md), so the
[countable dense homogeneity condition](../../theorems/not-separable-implies-countable-dense-homogeneous.md)
holds vacuously.
