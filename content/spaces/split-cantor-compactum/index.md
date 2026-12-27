---
name: 'Split Cantor compactum over a saturated $\lambda^\prime$-set'
family: split-cantor-powers
hypothesis: [single]
order: 1
witness:
  A: TopologyByExample.SplitPower.minimal
  I: Unit
example: '$A(Y_1)$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'a split Cantor compactum'
---
## Definition

Take the [split Cantor compactum](../../families/split-cantor-powers/index.md) $A(Y)$ itself,
viewed as a power on one coordinate. An example is obtained by
splitting the points of [a set $Y_1$ of size $\aleph_1$](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

This [compact](../../families/split-cantor-powers/values/compact.md)
[linearly ordered](../../families/split-cantor-powers/values/linearly-orderable.md) space is
[perfectly normal](../../families/split-cantor-powers/values/perfectly-normal.md). Its
[weight](../../families/split-cantor-powers/results/weight.md) is $|Y|$, in particular
$\aleph_1$ for the example. Both the factor and its
[square](../split-cantor-square/index.md) are
[countable dense homogeneous](../../families/split-cantor-powers/values/cdh.md).
