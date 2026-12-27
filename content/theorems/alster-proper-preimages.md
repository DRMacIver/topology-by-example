---
name: The Alster property under proper maps
kind: general
concerns: {properties: [alster]}
status: lean
lean: TopologyByExample.Alster.preimage
---
## Statement

Let $f:X\to Y$ be continuous and closed with compact fibres.
If $Y$ is [Alster](../properties/alster.md), so is $X$. In particular the Alster property passes
to closed subspaces.

## Proof

Use the [filter criterion](alster-filter-criterion.md).
Given a proper countably complete filter on $X$, push it forward along $f$
and refine the resulting filter on $Y$ to contain all neighbourhoods of a
compact set $K$. Adjoin the preimages of this refined filter to the
original one. This generates a proper countably complete filter. Indeed,
each original filter member has image in the pushforward, so it meets
every such preimage, and both filters are countably complete.

The set $f^{-1}[K]$ is compact. To see this, cover its fibres by finitely
many members of any given open cover, making one finite choice for each
$y\in K$. If $U$ is the union for $y$, then $Y\setminus f[X\setminus U]$
is an open neighbourhood of $y$ with preimage contained in $U$.
Take finitely many such neighbourhoods covering $K$. The same formula
applied to an open set $U$ containing $f^{-1}[K]$ gives a neighbourhood of
all of $K$. Thus the new filter contains $U$. For a closed subspace use
the inclusion map. $\blacksquare$
