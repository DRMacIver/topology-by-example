---
name: 'Saturations of sequentially compact sets'
kind: general
concerns:
  properties: [sequentially-compact]
status: lean
lean: TopologyByExample.isSeqCompact_saturation
---
## Statement

If a subspace $A$ of $X$ is [sequentially compact](../properties/sequentially-compact.md),
its saturation, the intersection of the open sets containing $A$,
is sequentially compact.

## Proof

Given a sequence $(x_n)$ in the saturation, choose
$a_n\in A\cap\overline{\{x_n\}}$. This intersection is nonempty,
since otherwise $X\setminus\overline{\{x_n\}}$ would be an open set
containing $A$ and missing $x_n$. Choose a subsequence
$a_{n_k}\to a\in A$. Each open neighbourhood of $a$ contains
$a_{n_k}$ eventually and hence contains $x_{n_k}$ eventually.
Thus $x_{n_k}\to a$. $\blacksquare$
