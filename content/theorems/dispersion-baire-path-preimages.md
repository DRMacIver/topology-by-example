---
name: Inverse images of small closed path connected sets at a dense set of points
kind: general
concerns: {properties: [regular, t2, second-countable, contractible, has-countable-dispersion-set, baire, path-connected]}
status: lean
lean: TopologyByExample.DendriteTheory.exists_dense_isGδ_path_preimages
---
## Statement

Let $X$ be [regular](../properties/regular.md),
[Hausdorff](../properties/t2.md),
[second countable](../properties/second-countable.md) and
[contractible](../properties/contractible.md), with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Let $f:Y\to X$ be continuous, with $Y$ a [Baire space](../properties/baire.md).
There is a dense $G_\delta$ subset $G$ of $Y$ such that for every
$y\in G$ and every neighbourhood $U$ of $f(y)$ there is a closed path
connected set $C\subseteq U$ for which $f^{-1}(C)$ is a neighbourhood of $y$.

## Proof

Choose a [countable network of closed path connected sets](dispersion-closed-path-network.md)
in $X$. For each member $C$ of this network the boundary of $f^{-1}(C)$
is closed with empty interior, since $f^{-1}(C)$ is closed. Removing
all these boundaries from $Y$ leaves a dense $G_\delta$ set $G$ by
the Baire property.

If $y\in G$, choose a network member $C$ with $f(y)\in C\subseteq U$.
Then $y\in f^{-1}(C)$ and $y$ misses its boundary, so $y$ belongs to
its interior. $\blacksquare$
