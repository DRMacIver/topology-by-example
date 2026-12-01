---
name: A closed discrete edge in a deleted product
kind: general
status: lean
lean: TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
concerns:
  properties: [discrete, countable-extent]
---
## Statement

Let $a\in X$ and $b\in Y$, with $\{b\}$ closed in $Y$. If every point of
$X\setminus\{a\}$ is isolated in $X$, then the edge
$(X\setminus\{a\})\times\{b\}$ is closed and discrete in
$(X\times Y)\setminus\{(a,b)\}$.

## Proof

The edge is the inverse image of $\{b\}$ under the second projection, hence
closed. For each $x\ne a$, the inverse image of the open singleton $\{x\}$
under the first projection meets the edge only in $(x,b)$. $\blacksquare$
