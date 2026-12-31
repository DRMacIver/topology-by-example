---
name: 'Selection via a monotonically normal image of a space of pointwise countable type'
kind: general
concerns:
  properties: [monotonically-normal, pointwise-countable-type, countable-tightness, strictly-frechet-urysohn, alpha-1]
status: lean
lean: TopologyByExample.Alpha.selection_of_monotone_image
---
## Statement

Suppose $Y$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
and admits a continuous injection into a
[monotonically normal](../properties/monotonically-normal.md) space.
Then $Y$ has [$\alpha_1$](../properties/alpha-1.md). With
[countable tightness](../properties/countable-tightness.md), $Y$ is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Fix a closed separable subspace $C$ of $Y$. It has pointwise
countable type. Indeed, intersect a compact witness and its
outer base with $C$. A relatively open set containing the
intersection with the witness lifts to an open set containing the
whole witness by adjoining $Y\setminus C$.

The image of $C$ is a [monotonically normal](subspace-monotonically-normal.md)
separable space and hence [hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
Its points are $G_\delta$, since for each $x$ one can separate $x$
from all other points by pairs of disjoint open sets and cover the
punctured space by countably many of the open sets missing $x$.
The injection makes $C$ Hausdorff and pulls these $G_\delta$
singletons back to singletons. Thus $C$ is
[first countable](pointwise-countable-type-gdelta-points-first-countable.md).
The [closed separable subspace test](alpha-countable-closure-selection.md)
finishes the proof. $\blacksquare$
