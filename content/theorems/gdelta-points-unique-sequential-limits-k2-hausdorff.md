---
name: Unique sequential limits detect $k_2$-Hausdorffness at countable pseudocharacter
kind: implication
hypotheses: [gdelta-points, unique-sequential-limits]
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.CompactTests.k2h_of_gdeltaPoints
---
## Statement

A space with [$G_\delta$ points](../properties/gdelta-points.md) and
[unique sequential limits](../properties/unique-sequential-limits.md)
is [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The diagonal of $X$ is sequentially closed in $X\times X$. Indeed, a
sequence $(x_n,x_n)$ converging to $(a,b)$ gives both $a$ and $b$ as
limits of $(x_n)$, so $a=b$.

Each singleton in $X\times X$ is a $G_\delta$, by taking inverse images
of the two coordinate singletons and intersecting. For continuous maps
$f,g:K\to X$ from a compact Hausdorff space, apply the
[compact Hausdorff test for sequentially closed sets](gdelta-points-k2-space-implies-sequential.md)
to the map $t\mapsto(f(t),g(t))$. The inverse image of the diagonal
is closed, as required. $\blacksquare$
