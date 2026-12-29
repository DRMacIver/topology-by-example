---
name: Local countability properties under inducing surjections
kind: general
concerns:
  properties: [locally-ccc, locally-lindelof, locally-separable, locally-countable-network, locally-countable-k-network]
status: lean
lean: TopologyByExample.HasNeighbourhoods.countability_agreement
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are
precisely the inverse images of open sets of $Y$. Then $X$ and $Y$
agree on each of the following properties.

* The [local countable chain condition](../properties/locally-ccc.md).
* [Local Lindelöfness](../properties/locally-lindelof.md).
* [Local separability](../properties/locally-separable.md).
* Having a [neighbourhood with a countable network](../properties/locally-countable-network.md) at each point.
* Having a [neighbourhood with a countable $k$-network](../properties/locally-countable-k-network.md) at each point.

## Proof

The map $f$ is open since $f(f^{-1}(V))=V$ for every open $V$ in
$Y$. Thus a neighbourhood of $x$ maps to a neighbourhood of $f(x)$,
and continuity gives the reverse passage by inverse images.
For every $S\subseteq X$ the restriction $S\to f(S)$ still induces the
topology of its domain, since $S\cap f^{-1}(V)$ is the inverse image
of $f(S)\cap V$ under this restriction. It therefore suffices to prove
that the five conditions on the neighbourhood subspaces themselves
are invariant under such surjections.

Open covers and their subcovers correspond under inverse image by
$f$, so [Lindelöfness](../properties/lindelof.md) is invariant.
Choose a section $s:Y\to X$, so $f\circ s$ is the identity.
The equality $s^{-1}(f^{-1}(V))=V$ shows that $s$ also induces the
topology of its domain. Its image is dense since it meets every
nonempty $f^{-1}(V)$.

Both maps are continuous with dense image. Such maps
[preserve separability](continuous-image-separable.md). They also
preserve the [countable chain condition](../properties/countable-chain-condition.md),
since pairwise disjoint nonempty open sets have pairwise disjoint
nonempty open inverse images.

Finally, [networks](../properties/countable-network.md) pull back
along either map. Indeed, for an open set written as $g^{-1}(V)$,
where $g$ is one of the maps and $V$ is open, pull back a network
member containing $g(x)$ and contained in $V$ for each $x\in g^{-1}(V)$.
For a [$k$-network](../properties/countable-k-network.md), a compact
set $K\subseteq g^{-1}(V)$ has compact image in $V$. Pull back a
finite cover of $g(K)$ by network members contained in $V$.
In both cases the inverse images of a countable family form a
countable family. $\blacksquare$
