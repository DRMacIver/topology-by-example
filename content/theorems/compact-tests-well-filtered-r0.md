---
name: Detecting closed sets by compact intersections in well-filtered R₀ spaces
kind: general
concerns:
  properties: [k2-space, well-filtered, r0, sequential]
status: lean
lean: TopologyByExample.CompactRadialLayers.closed_of_wellFiltered_r0
---
## Statement

Suppose $X$ is [compactly generated](../properties/k2-space.md),
[well-filtered](../properties/well-filtered.md) and [R₀](../properties/r0.md).
Let $A\subseteq X$ be sequentially closed. If $A\cap C$ is compact
for every compact subset $C$ of $X$, then $A$ is closed.

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff, and let
$t\in\overline{f^{-1}(A)}$. For each closed neighbourhood $N$ of $t$,
the set $A\cap f[N]$ is nonempty and compact. Let $B_N$ be its
saturation, the intersection of all open sets containing it.
This is still compact, since the union of finitely many open sets
covering $A\cap f[N]$ covers $B_N$ as well.

The sets $B_N$ form a filtered family, since
$B_{M\cap N}\subseteq B_M\cap B_N$. Well-filteredness applied to
the empty open set gives a point $z$ common to them all. In particular
$z\in B_K$, so $z$ lies in every neighbourhood of some $x\in A\cap f[K]$.
Indeed, otherwise $X\setminus\overline{\{z\}}$ would be an open set
containing $A\cap f[K]$ but missing $z$.

Every open neighbourhood $U$ of $f(t)$ contains some $f[N]$ by
regularity of $K$, hence contains $B_N$ and therefore $z$.
By R₀ every neighbourhood of $z$ contains $x$, so the constant
sequence at $x$ converges to $f(t)$. Thus $f(t)\in A$.
This proves $f^{-1}(A)$ is closed, as required. $\blacksquare$
