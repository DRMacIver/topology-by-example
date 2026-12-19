---
name: A two-point quasicomponent made by collapsing two closed sets
kind: general
concerns:
  properties: [zero-dimensional, totally-separated, connected-quasicomponents]
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.quasicomponent_collapseTwo
---
## Statement

Let $A,B$ be disjoint closed sets in a
[zero-dimensional](../properties/zero-dimensional.md) space $X$.
Suppose no clopen set contains $A$ and misses $B$. In the quotient
collapsing $A,B$ to two distinct points $p_A,p_B$, the
[quasicomponent](../properties/connected-quasicomponents.md) of
$p_A$ is $\{p_A,p_B\}$.

## Proof

Both sets are nonempty since otherwise the empty set or $X$ would
separate them. Every clopen neighbourhood of $p_A$ contains $p_B$,
as its inverse image would otherwise separate $A$ from $B$. The
complement of $\{p_A\}$ is open since its inverse image is
$X\setminus A$. Around any uncollapsed point choose a
[clopen neighbourhood](clopen-away-from-two-collapsed-sets.md)
inside that complement. Its own complement separates $p_A$ from the
chosen point. $\blacksquare$
