---
name: 'Continuum power of a split Cantor compactum'
family: split-cantor-powers
hypothesis: [continuum]
order: 6
witness:
  A: TopologyByExample.SplitPower.minimal
  I: ℝ
witness_proofs:
  continuum: 'Cardinal.mk_real'
example: '$A(Y_1)^{\mathbb R}$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'a continuum power of a split Cantor compactum'
---
## Definition

Take $\mathfrak c$ copies of a [split Cantor compactum](../../families/split-cantor-powers/index.md)
and form their product. For instance use $A(Y_1)^{\mathbb R}$
with [the chosen splitting set](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

The power is [separable](../../families/split-cantor-powers/values/separable.md) and
[bihomogeneous](../../families/split-cantor-powers/values/bihomogeneous.md) but
[fails countable dense homogeneity](../../families/split-cantor-powers/values/not-cdh.md).
There is a [nontrivial convergent sequence](../../families/split-cantor-powers/values/sequence.md)
and also a [countable dense subset](../../theorems/continuum-power-divergent-dense.md)
in which no injective sequence converges anywhere in the power.
