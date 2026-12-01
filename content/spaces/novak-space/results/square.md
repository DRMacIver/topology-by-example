---
name: The square is not countably compact
status: lean
lean: TopologyByExample.NovakSpace.not_countablyCompactSpace_square
---
## Statement

The product $X\times X$ is not countably compact.

## Proof

The graph of $f$ is closed in $\beta\mathbb N\times\beta\mathbb N$.
Its intersection with $X\times X$ is exactly
$\{(\hat n,f(\hat n)):n\in\mathbb N\}$: the map preserves principal
points, and $P\cap f(P)=\emptyset$ excludes every nonprincipal point.
If $X\times X$ were countably compact, this closed subset and then its
first-coordinate image $D$ would be countably compact. But $D$ is an
infinite discrete space. $\blacksquare$
