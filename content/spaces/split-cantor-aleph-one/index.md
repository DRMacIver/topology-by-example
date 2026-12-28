---
name: 'First uncountable power of a split Cantor compactum'
family: split-cantor-powers
hypothesis: [aleph-one]
order: 5
witness:
  A: TopologyByExample.SplitPower.minimal
  I: TopologyByExample.SplitPower.FirstIndex
witness_proofs:
  aleph-one: 'TopologyByExample.SplitPower.mk_first'
example: '$A(Y_1)^{\omega_1}$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'a first uncountable power of a split Cantor compactum'
---
## Definition

Take $\aleph_1$ copies of a [split Cantor compactum](../../families/split-cantor-powers/index.md)
and form their product, for example $A(Y_1)^{\omega_1}$ with
[the chosen splitting set](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

The power is [separable](../../families/split-cantor-powers/values/separable.md) and has
[uncountable tightness](../../families/split-cantor-powers/values/not-countable-tightness.md).
Three cardinal comparisons determine whether it is
[sequentially compact](sequentially-compact.md), whether it
[contains $\beta\mathbb N$](contains-beta-nat.md) and whether its
[cardinality is the continuum](cardinality-c.md). Under CH it
[fails countable dense homogeneity](../../families/split-cantor-powers/results/first-no-cdh.md).
Under [Martin's axiom at $\aleph_1$](../../families/split-cantor-powers/results/first-cdh.md)
it is countable dense homogeneous.
