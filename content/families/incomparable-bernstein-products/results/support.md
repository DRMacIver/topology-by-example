---
name: 'Two fixed coordinate fibres'
order: 7
status: lean
lean: TopologyByExample.BernsteinCross.fixed
---
## Statement

Let $i\ne j$ in $A$, $a\in G_i$ and $b\in G_j$. A continuous self-map
of $X_A$ fixing every point with $x_i=a$ or $x_j=b$ is the identity.

## Proof

To check coordinate $k$ of the image of $x$, replace $x_i$ by $a$ if
$k\ne i$, and replace $x_j$ by $b$ if $k=i$. This gives a fixed point
with the same $k$th coordinate, so the claim follows from
[coordinate independence](coordinates.md). $\blacksquare$
