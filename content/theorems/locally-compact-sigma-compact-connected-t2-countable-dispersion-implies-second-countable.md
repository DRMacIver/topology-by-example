---
name: Second countability from a countable dispersion set and compact neighbourhoods
kind: implication
hypotheses: [weakly-locally-compact, sigma-compact, connected, t2, has-countable-dispersion-set]
conclusion: second-countable
status: lean
lean: TopologyByExample.DispersionNetwork.second
references:
  - source: banakh-et-al-suslinian-number
    locator: Theorem 1, p. 3
    note: The light map argument motivates the use of components to construct a network.
---
## Statement

A [connected](../properties/connected.md), [σ-compact](../properties/sigma-compact.md)
Hausdorff space in which every point has a compact neighbourhood is
[second countable](../properties/second-countable.md) if it has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $D$ be such a set in $X$. Suppose $X$ has at least two points.
Every nondegenerate compact connected subset meets $D$ in at least two
points. Otherwise it is totally disconnected or has a dispersion point.
The latter would make it [biconnected](dispersion-point-implies-biconnected.md),
[impossible for such a compact space](compact-t2-biconnected-implies-subsingleton.md).

For each pair of distinct points of $D$ take disjoint closed neighbourhoods.
List the complements of their interiors as $V_1,V_2,\ldots$, adding copies
of $X$ if necessary. For every $x$ and every pair, some $V_i$ contains
$x$ in its interior and misses at least one point of the pair.

Choose compact sets $K_n$ whose interiors cover $X$. Intersect each $K_n$
with all possible finite intersections of the $V_i$. From each resulting
compact set record every component meeting $D$. There are only countably
many recorded sets.

We claim they form a network. Fix $x$ in the interior of $K_n$. At stage
$m$ intersect $K_n$ with those $V_i$ for which $i\le m$ and $x$ belongs
to the interior of $V_i$. In this compact neighbourhood the component
$C_m$ of $x$ is nondegenerate. Indeed, if it were a singleton, it would
be the intersection of the clopen neighbourhoods of $x$ in the compact
space. By compactness a finite intersection would lie inside the interior
of the compact neighbourhood. This would be a clopen neighbourhood in
$X$. Connectedness would make it all of $X$, contradicting the singleton
component. Thus $C_m$ is recorded.

The decreasing intersection of the $C_m$ is compact and connected and
contains at most one point of $D$, so it equals $\{x\}$. By compactness
every neighbourhood of $x$ contains some $C_m$, proving the claim.
The network restricts to each $K_n$, which is therefore
[second countable](compact-hausdorff-countable-network-second-countable.md).
The interiors now give a countable open cover by second countable
subspaces, as required. $\blacksquare$
