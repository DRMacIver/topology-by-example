---
name: 'Cube of a split Cantor compactum'
family: split-cantor-powers
hypothesis: [cube]
order: 3
witness:
  A: TopologyByExample.SplitPower.minimal
  I: Fin 3
witness_proofs:
  cube: '⟨Equiv.refl _⟩'
example: '$A(Y_1)^3$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'the cube of a split Cantor compactum'
---
## Definition

Take $A(Y)^3$ for the [split Cantor compactum](../../families/split-cantor-powers/index.md)
over $Y$. The example uses [a splitting set of size $\aleph_1$](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

This [compact](../../families/split-cantor-powers/values/compact.md)
[Hausdorff](../../families/split-cantor-powers/values/t2.md) space is normal,
[separable](../../families/split-cantor-powers/values/separable.md) and
[countable dense homogeneous](../../families/split-cantor-powers/values/cdh.md). It
[fails hereditary normality](../../families/split-cantor-powers/values/not-completely-normal.md).
Some [open subspace](../../families/split-cantor-powers/results/nonnormal.md) is locally compact,
separable and countable dense homogeneous yet fails normality.
