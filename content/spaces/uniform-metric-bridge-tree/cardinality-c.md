---
value: independent
cases:
- axioms:
  - continuum-power-aleph-one
  value: true
  status: lean
  lean: TopologyByExample.MetricBridge.uniform_cardinality_continuum
- axioms:
  - ~continuum-power-aleph-one
  value: false
  status: lean
  lean: TopologyByExample.MetricBridge.uniform_not_cardinality_continuum
---
Write $Y$ for the tree. We show that $|Y|=2^{\aleph_1}$; this equals $\mathfrak c$ if and only if [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). Here $|I|=\aleph_1$, and $M$ consists of the characteristic functions of the members of a $\sigma$-algebra $\mathcal A$ on $\mathcal P(I)$.

The [generators of $\mathcal A$](../small-fan-test-tree/index.md) are the singletons, the supports of $\aleph_1$ given points, and sets indexed by pairs of subsets of $I$, so there are at most $2^{\aleph_1}$ of them. A $\sigma$-algebra with at most $2^{\aleph_1}$ generators has at most $(2^{\aleph_1})^{\aleph_0}=2^{\aleph_1}$ members: close the generators under complements and countable unions in $\omega_1$ steps. So $|M|\le2^{\aleph_1}$, and there are at most $2^{\aleph_1}$ sequences in $M$ with a limit in $M$. Hence every retained vertex has at most $2^{\aleph_1}$ retained children and test blocks, and a block has $\mathfrak c\le2^{\aleph_1}$ points. There are $\aleph_1$ apexes and countably many stages, and so $|Y|\le2^{\aleph_1}$.

For the converse fix an apex $a$. For $D\subseteq I$ the singleton $\{D\}$ belongs to $\mathcal A$, so its characteristic function $x_D$ is a point of $M$. Since $I$ has more than two subsets, there is a set $E\subseteq I$ different from $D$ and from $I\setminus D$. Then $x_D$ vanishes at the complementary coordinates $E$ and $I\setminus E$. So $x_D$ is one of the labels of children in the [fan bridge tree](../fan-bridge-tree/index.md), and $a$ has a retained child with label $x_D$. Different sets $D$ give different children, and so $|Y|\ge2^{\aleph_1}$. $\blacksquare$
