---
name: 'Locally separable semi-Hausdorff W-spaces have countable pseudocharacter'
kind: implication
hypotheses: [w-space, locally-separable, semi-hausdorff]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.WSpace.gdelta_semi
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[semi-Hausdorff](../properties/semi-hausdorff.md)
[$W$-space](../properties/w-space.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x$. For every $y\ne x$, some regular open neighbourhood of
$x$ omits $y$. It contains a member of the
[countable family at $x$](w-space-locally-separable-regular-open.md).
The intersection of that family is therefore $\{x\}$. $\blacksquare$
