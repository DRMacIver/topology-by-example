---
name: Separating a point of one closed set from another closed set
kind: general
concerns:
  properties: [pseudonormal, normal, t0]
status: lean
lean: TopologyByExample.MinimalSeparation.separate
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md). Suppose the closure
of every singleton contains a nonempty countable closed set. For disjoint
closed sets $A,B$ and any $x\in A$ there is an open neighbourhood of $x$
whose closure misses $B$.

## Proof

Choose a nonempty countable closed set $F\subseteq\overline{\{x\}}$.
It lies in $A$, so pseudonormality gives disjoint open neighbourhoods
$U,V$ of $F,B$. Since $U$ meets the closure of $\{x\}$, it contains $x$.
Its closure misses $V$ and hence $B$. $\blacksquare$

## Applications

The hypothesis holds when all point closures are compact and each class
of topologically indistinguishable points is countable. Indeed, by the
finite intersection property and Zorn's lemma, each point closure contains
a minimal nonempty closed subset. Every point of that subset has the whole
subset as its closure. Its points are therefore indistinguishable.
