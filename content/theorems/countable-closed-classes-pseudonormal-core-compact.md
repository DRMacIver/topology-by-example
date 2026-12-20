---
name: Compact closures in core-compact spaces with countable closed classes
kind: general
concerns: {properties: [pseudonormal, core-compact, locally-relatively-compact]}
status: lean
lean: TopologyByExample.MinimalCompact.core
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose each singleton closure contains a countable closed class of
topologically indistinguishable points, meaning a full class of points
belonging to the same open sets. Then $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x$ and choose such a class $F\subseteq\overline{\{x\}}$. For some
$y\in F$ choose an open neighbourhood $U$ with $U\ll X$. Since the points
of $F$ are indistinguishable, $F\subseteq U$.

By pseudonormality, $F$ and $X\setminus U$ have disjoint open
neighbourhoods $V$ and $W$. Since $V$ meets $\overline{\{x\}}$, it
contains $x$. Its closure misses $W$ and hence lies in $U$.

Given a cover of $\overline V$ by open subsets of $X$, add
$X\setminus\overline V$ to obtain a cover of $X$. Since $U\ll X$,
finitely many members cover $U$. Discarding the added set leaves a
finite cover of $\overline V$, proving compactness. $\blacksquare$
