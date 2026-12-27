---
name: 'Neighbourhoods in the uncountable block trees'
kind: general
concerns:
  properties: [locally-lindelof, locally-ccc, uniquely-homogeneous, cut-point-space]
status: lean
lean: TopologyByExample.LargeBlockTrees.local_obstructions
---
## Statement

For any uncountable alphabet $A$ the [tree of hyperconnected blocks](large-block-trees.md)
is neither [locally Lindelöf](../properties/locally-lindelof.md) nor
[locally ccc](../properties/locally-ccc.md).

## Proof

Use the coordinates $D_g$ from the [block tree construction](large-block-trees.md).
Write $g_i=a_i^{-1}$. The open sides
$$V_i=\{z:D_{g_i}(z)\ne i\}$$
are pairwise disjoint. Every star at $g_i$ contains the identity, in
position $i$. Let $U$ be an open neighbourhood of the identity.
Its trace on that star intersects the complement of position $i$,
since the block is hyperconnected and singletons are closed.
Choose a point $x_i$ in this intersection. Then $x_i\in U\cap V_i$.

Each star meets the marked set in at most one point. Indeed, for
$i\ne j$ we have $D_{g_i}(x_j)=i$, as $D_{g_i}$ is constant on the
star at $g_j$. But $D_{g_i}(x_i)\ne i$. A star containing both points
must therefore be the star at $g_i$ and, by symmetry, the star at
$g_j$, a contradiction. The marked set has closed trace on every
star, so it is closed. Apply the
[closed transversal criterion](closed-transversals-local-obstruction.md). $\blacksquare$
