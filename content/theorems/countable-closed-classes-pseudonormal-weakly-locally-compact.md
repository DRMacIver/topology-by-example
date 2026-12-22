---
name: Compact closures from compact neighbourhoods of countable closed classes
kind: general
concerns: {properties: [pseudonormal, weakly-locally-compact, locally-relatively-compact]}
status: lean
lean: TopologyByExample.MinimalCompact.weak
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md) and
[weakly locally compact](../properties/weakly-locally-compact.md).
Suppose each singleton closure contains a countable closed class of
topologically indistinguishable points, meaning a full class of points
belonging to the same open sets. Then $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x$ and choose such a class $F\subseteq\overline{\{x\}}$.
Take a compact neighbourhood $K$ of some $y\in F$. The open set
$U=\operatorname{int} K$ contains $y$ and hence all of $F$.

By pseudonormality, $F$ and $X\setminus U$ have disjoint open
neighbourhoods $V$ and $W$. Since $V$ meets $\overline{\{x\}}$, it
contains $x$. Its closure misses $W$, so
$\overline V\subseteq U\subseteq K$. Thus $\overline V$ is compact
as a closed subset of $K$. $\blacksquare$
