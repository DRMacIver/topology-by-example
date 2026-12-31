---
name: Inversion is continuous for the compact-open topology on a compact KC space
kind: general
status: lean
lean: TopologyByExample.CompactOpenTests.continuous_symm_of_compact_kc
concerns:
  properties: [compact, kc-space, compact-open-homeo-group]
---
## Statement

On the homeomorphisms of a [compact](../properties/compact.md)
[KC space](../properties/kc-space.md), inversion is continuous for
the [compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

For a compact set $K$ and an open set $U$ in $X$, write
$[K,U]=\{h:h(K)\subseteq U\}$. Then
$$
h^{-1}\in[K,U]\quad\Longleftrightarrow\quad
h\in[X\setminus U,X\setminus K].
$$
The set $X\setminus U$ is closed in a compact space and hence compact.
The set $X\setminus K$ is open by the KC property. Thus the inverse
image of each subbasic open set is open. $\blacksquare$
