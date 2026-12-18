---
name: "A nonconstant path and a countable dispersion set give a countable network in a group"
kind: implication
hypotheses: [admits-topological-group-structure, has-countable-dispersion-set, ~totally-path-disconnected]
conclusion: countable-network
status: lean
lean: TopologyByExample.DispersionGroups.network
---
## Statement

A [topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a [nonconstant path](../properties/totally-path-disconnected.md)
has a [countable network](../properties/countable-network.md).

## Proof

Let $D$ be a countable dispersion set and $p$ a nonconstant path.
Applying the [covering formula](dispersion-group-cover.md) to the image
of $p$ shows that the maps $f_d(t)=dp(t)^{-1}$ for $d\in D$ jointly
cover the group. Take the images of a countable base of the unit interval
under all these maps. Given $x$ in an open set $U$, write $x=f_d(t)$ and
choose a basic neighbourhood of $t$ inside $f_d^{-1}(U)$. Its image
contains $x$ and lies inside $U$. $\blacksquare$
