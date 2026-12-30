---
name: Partial binary functions with private columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedPartialCube.Space
  module: TopologyByExample.Spaces.MarkedPartialCube
forms:
  subject: the space of partial binary functions with private columns
---
## Definition

Let $I=\mathcal P(\mathbb R)\times\mathbb N$. The points of $X$ are
finite partial functions $p\colon I\rightharpoonup\{0,1\}$. Assign to
each $p$ a different column $\{A_p\}\times\mathbb N$. This is possible
since there are $2^{\mathfrak c}$ columns and just as many finite
partial functions.

For each $p$ choose a binary function $\widehat p$ on the union of
its domain and its assigned column, agreeing with $p$ on its domain.
For a finite partial function $s$ put
$$
[s]=\{p\in X:s\subseteq\widehat p\},
$$
where inclusion means inclusion of graphs. Use these sets as a base.
Every $[s]$ contains $s$ itself. Two basic sets intersect precisely
when their requirements agree on the common domain, and then their
intersection is the basic set for the union of the requirements.

## Description

The columns distinguish the points, giving the
[$T_1$ property](t1.md). The basis consists of
[regular open sets](semiregular.md), so the space is
[semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
It is [first countable](first-countable.md) and satisfies the
[countable chain condition](countable-chain-condition.md), yet both its
[cardinality](cardinality-at-most-c.md) and its
[density](density-at-most-c.md) exceed $\mathfrak c$.
