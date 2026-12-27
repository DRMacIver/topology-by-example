---
name: 'Countably infinite power of a split Cantor compactum'
family: split-cantor-powers
hypothesis: [countable, infinite]
hypothesis_phrase: '$I$ is countably infinite'
order: 4
witness:
  A: TopologyByExample.SplitPower.minimal
  I: ℕ
example: '$A(Y_1)^{\mathbb N}$ with $|Y_1|=\aleph_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitPowerStudy
forms:
  subject: 'a countably infinite power of a split Cantor compactum'
---
## Definition

Take a countably infinite product of copies of the same
[split Cantor compactum](../../families/split-cantor-powers/index.md). For instance use
$A(Y_1)^{\mathbb N}$ for [a splitting set of size $\aleph_1$](../../families/split-cantor-powers/results/first-uncountable.md).

## Description

Every [open subspace](../../families/split-cantor-powers/results/open-subspaces.md) is separable
and countable dense homogeneous. Every
[nonempty clopen subset](../../families/split-cantor-powers/results/clopen.md) is homeomorphic to
the entire power. Although the power is
[first countable](../../families/split-cantor-powers/values/first-countable.md), no point has a
[metrizable neighbourhood](../../families/split-cantor-powers/values/not-locally-metrizable.md).
