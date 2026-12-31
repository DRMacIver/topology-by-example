---
name: 'Continuous surjections with discrete fibres preserve countable extent'
kind: general
concerns:
  properties: [countable-extent]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.extent_image
---
## Statement

Let $f:X\to Y$ be a continuous surjection whose fibres $f^{-1}(y)$
are [discrete](../properties/discrete.md) subspaces. If $X$ has
[countable extent](../properties/countable-extent.md), so does $Y$.

## Proof

The inverse image of a closed discrete set $A\subseteq Y$
is closed and discrete. To isolate $x$ in that inverse image,
intersect an open set isolating $x$ in its fibre with the
inverse image of an open set isolating $f(x)$ in $A$.
Thus $f^{-1}(A)$ is countable, and its image is all of $A$.
$\blacksquare$
