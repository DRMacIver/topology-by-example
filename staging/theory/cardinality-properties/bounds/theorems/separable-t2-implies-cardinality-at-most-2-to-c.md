---
name: Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- separable
- t2
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
---
## Statement

Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Choose a countable dense subset $D$. Associate to each point $x$ the collection of subsets $A\subseteq D$ for which $x\in\overline A$. This assignment is injective: if $x\ne y$, choose disjoint open neighbourhoods $U,V$ of $x,y$. Density gives $x\in\overline{U\cap D}$, while $y\notin\overline{U\cap D}$ because $V$ misses $U$. There are at most $2^{2^{\aleph_0}}=2^{\mathfrak{c}}$ collections of subsets of $D$. $\blacksquare$
