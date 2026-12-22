---
name: An exchanged pair of ultraconnected open sets in dimension one
kind: general
concerns:
  properties: [artinian, countably-compact, coherent, connected, dim-at-most-one,
    countable-homeomorphism-group, abelian-homeomorphism-group, compact, has-isolated-point,
    homeomorphism-fixed-point-property, ultraconnected]
status: lean
lean: TopologyByExample.ArtinianSpace.exchanged_pair
---
## Statement

Let $X$ be a connected noncompact [Artinian](../properties/artinian.md)
space of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably compact](../properties/countably-compact.md)
and [coherent](../properties/coherent.md), has no isolated points and
has a countable abelian homeomorphism group.

If $f$ is a fixed-point-free homeomorphism of $X$, then $X$ is the
union of two intersecting noncompact
[ultraconnected](../properties/ultraconnected.md) open sets
exchanged by $f$. Every compact closed subset of $X$ is empty.

## Proof

Write $x\le y$ when $y\in\overline{\{x\}}$. Take a finite cover by
pairwise incomparable nonempty ultraconnected open sets
[with no triple intersection](artinian-dimension-one-ultraconnected-cover.md).
A member of this cover lies in one member of any finite open cover
of it, by ultraconnectedness. It follows that $f$ permutes the given
cover. Indeed, $f(U)$ lies in some member $V$, and $f^{-1}(V)$ lies
in some member $W$. Then $U\subseteq W$, so $U=W$ and $f(U)=V$.

Choose a noncompact member $U$. Each compact set $K$ admits
$u\in U$ with no specialisation in $K$. Otherwise the minimal
open neighbourhoods of points of $K$ cover $U$, and a finite
subcover of $K$ still covers $U$ since open sets are lower sets.
Then one such neighbourhood $\mathord\downarrow z$ contains $U$.
It lies in any cover member containing $z$, so incomparability
forces $U=\mathord\downarrow z$, a compact set. In particular
$U$ misses every compact closed set. If $x$ were in both, any
$u\in U$ would have a common specialisation in $U$ with $x$,
and this specialisation would lie in the closed set.

The points with a distinct indistinguishable partner form a
[finite set](countable-homeomorphism-group-finite-inseparable-points.md).
Choose $u_0$ in $U$ with no specialisation in this finite set.
If $f(U)=U$, recursively choose $u_{n+1}$ in $U$ above both $u_n$
and $f(u_n)$. By countable compactness, coherence and Artinianity,
the sequence has a [least upper bound](artinian-ultraconnected-coherent-invariant-classes.md)
$y$ in $X$. As $f^{-1}(y)$ also bounds it, $f(y)\le y$.
[Comparable points in one orbit](artinian-comparable-orbit-points.md)
are indistinguishable. By the choice of $u_0$ this forces $f(y)=y$,
a contradiction.

Every nonempty open set contains a nonempty minimal open subset,
which has two distinct points since there are no isolated points.
Those points are indistinguishable. Their transposition commutes
with $f$, so $f$ preserves the pair. Applying this to $U$ gives
$U\cap f(U)\ne\varnothing$. If another cover member $V$ meets
$U$, some point in $U\cap V$ has its
image there too. Now $U,V,f(U)$ have a common point, forcing
$V=f(U)$. The same argument applied to $f(U)$ shows that its
only neighbour is $U$ and that $f^2(U)=U$. Their union is clopen
and hence all of $X$. Both pieces miss every compact closed set,
as required. $\blacksquare$
