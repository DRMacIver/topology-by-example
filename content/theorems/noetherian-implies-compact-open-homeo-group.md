---
name: The compact-open homeomorphism group of a Noetherian space
kind: implication
hypotheses: [noetherian]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpen_of_noetherian
---
## Statement

The [homeomorphism group with the compact-open topology](../properties/compact-open-homeo-group.md)
of any [Noetherian](../properties/noetherian.md) space is a topological group.

## Proof

Write $[K,U]=\{f:f(K)\subseteq U\}$ for a subbasic open set. All subsets of the
space are compact. If $gf\in[K,U]$, put $V=g^{-1}(U)$. Then $[K,V]\times[V,U]$
is a neighbourhood of $(f,g)$ sent into $[K,U]$ by composition.

For inversion, first observe that $h(U)\subseteq U$ implies $h(U)=U$. Otherwise
the successive inverse images of $U$ under $h$ form a strictly increasing sequence
of open sets. Suppose $f^{-1}\in[K,U]$. For each $g\in[U,f(U)]$, the observation
applied to $f^{-1}g$ gives $g(U)=f(U)\supseteq K$. Thus $[U,f(U)]$ is an open
neighbourhood of $f$ carried into $[K,U]$ by inversion. $\blacksquare$
