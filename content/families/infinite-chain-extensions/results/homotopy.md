---
name: The homotopy type
order: 4
status: lean
lean: TopologyByExample.InfiniteChain.contractible_iff
---
## Statement

The extension $E$ is contractible if and only if $Z$ is contractible.

## Proof

The inclusion and the [projection](kernel.md) are homotopy inverses.
Their composite on $Z$ is the identity. On $E$ the composite $k$ is
homotopic to the identity by using the identity until the last instant,
then $k$. Indeed the inverse image of an open $U$ under this homotopy
is $[0,1)\times U\ \cup\ [0,1]\times k^{-1}U$, since $k(y)\leq y$
implies $k^{-1}U\subseteq U$.

*From $Z$ to $E$.* A contraction of $Z$, composed with the projection
and inclusion, contracts $k$ to a constant map. Precede it with the
homotopy from the identity to $k$.

*From $E$ to $Z$.* Restrict a contraction of $E$ to $Z$ and compose
with the projection. $\blacksquare$
