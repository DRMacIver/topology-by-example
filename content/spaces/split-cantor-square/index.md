---
name: 'Square of a split Cantor compactum'
family: split-cantor-powers
hypothesis: [pair]
order: 2
witness:
  A: TopologyByExample.SplitPower.minimal
  I: Fin 2
witness_proofs:
  pair: '⟨Equiv.refl _⟩'
example: '$A(Y_1)^2$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'the square of a split Cantor compactum'
---
## Definition

Take $A(Y)^2$ for the [split Cantor compactum](../../families/split-cantor-powers/index.md)
over $Y$. In the example use [a splitting set of size $\aleph_1$](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

The square is [separable](../../families/split-cantor-powers/values/separable.md) and
[countable dense homogeneous](../../families/split-cantor-powers/values/cdh.md) while the compact
factor has [uncountable weight](../../families/split-cantor-powers/results/weight.md).
The square itself is [compact](../../families/split-cantor-powers/values/compact.md) and
[Hausdorff](../../families/split-cantor-powers/values/t2.md), hence normal. It
[fails perfect normality](../../families/split-cantor-powers/values/not-perfectly-normal.md).
Its [discrete subspace of split pairs](../../families/split-cantor-powers/results/pairs.md)
obstructs [hereditary normality](../../families/split-cantor-powers/results/jones-aleph-one.md)
whenever $2^{\aleph_1}>\mathfrak c$.
