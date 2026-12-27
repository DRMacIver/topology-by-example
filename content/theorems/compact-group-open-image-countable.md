---
name: 'A countable base for an open image of a compact group'
kind: general
concerns: {properties: [compact, admits-topological-group-structure, gdelta-points, separable, second-countable]}
status: lean
lean: TopologyByExample.MartinPower.group_image
---
## Statement

Let $p:G\to Y$ be an open continuous surjection from a compact
topological group onto a Hausdorff space. If $Y$ has a countable
dense set $D$ of $G_\delta$ points, then $Y$ is
[second countable](../properties/second-countable.md).

## Proof

The space $Y$ is compact Hausdorff. For each $d\in D$ choose
countably many continuous real functions $f_{d,n}$ whose common
zero set is $\{d\}$. Indeed write the singleton as an intersection
of open sets and separate $d$ from each complement.

Assign to $x\in G$ the tuple
$$
T(x)_{d,n}(g)=f_{d,n}(p(gx)).
$$
With the supremum metric on $C(G,\mathbb R)$ these functions
vary continuously with $x$, by joint continuity and compactness
of $G$. Thus $T[G]$ is a compact metrizable space in a countable
product and has a countable base.

If $T(x)=T(y)$, then $p(gx)=p(gy)$ whenever $p(gx)\in D$.
Such $g$ are dense, since right translation followed by $p$
is open. The equality set is closed, so taking $g=1$ gives
$p(x)=p(y)$.

For each basic open $B$ of $T[G]$ use the open set
$p[T^{-1}(B)]$ in $Y$. If $V$ is open and contains $p(x)$,
then the compact set $T[G\setminus p^{-1}(V)]$ misses $T(x)$.
Choose $B$ containing $T(x)$ and missing that compact set.
Then $p(x)\in p[T^{-1}(B)]\subseteq V$, as required.
$\blacksquare$
