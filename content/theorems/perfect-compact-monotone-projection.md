---
name: 'Saturating countably many open sets by one monotone map'
kind: general
status: lean
lean: TopologyByExample.Crossing.monotone_projection
concerns:
  properties: [compact, locally-connected, perfectly-normal, connected]
---
## Statement

Let $X$ be [compact](../properties/compact.md),
[locally connected](../properties/locally-connected.md) and
[perfectly normal](../properties/perfectly-normal.md).
For any countable family of open sets in $X$ there exists a continuous
map $q:X\to\mathbb R^{\mathbb N}$ with each nonempty fibre
[connected](../properties/connected.md) and each given set a union of fibres.

## Proof

Fix for each open set $U$ a continuous real function positive on $U$
and zero elsewhere, using perfect normality. Include $X$ in the
family. Repeatedly add the inverse images of rational open intervals
under the functions belonging to sets already listed. For each pair
of listed sets add a countable cover of their intersection by connected
open sets inside it. Such a cover exists since the intersection is
a countable union of closed compact sets and $X$ is locally connected.

After countably many rounds take the diagonal of the functions of
all listed sets, repeating coordinates if necessary. Every listed set
is saturated. A fibre inside an open set $V$ has an entire neighbourhood
of fibres inside $V$ since $q[X\setminus V]$ is closed. A basic
neighbourhood downstairs gives finitely many rational interval
conditions. At a lift, use the pairwise covers successively, with
$X$ for a single condition, to get a connected listed set inside
$V$ containing the whole fibre.

If the fibre were disconnected, its two closed pieces could be
enclosed in disjoint open sets by normality. A connected neighbourhood
of the fibre in their union is impossible. $\blacksquare$
