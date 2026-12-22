---
name: Covering and local properties of a closed subspace with finite complement
kind: general
concerns:
  properties: [compact, countably-compact, lindelof, locally-finite, locally-countable, coherent]
status: lean
lean: TopologyByExample.ClosedFiniteExtension.covers
---
## Statement

Let $X$ be closed in $Y$, with $Y\setminus X$ finite. The following
properties agree between $X$ and $Y$.

* [Compactness](../properties/compact.md),
  [countable compactness](../properties/countably-compact.md)
  and the [Lindelöf property](../properties/lindelof.md).
* [Local finiteness](../properties/locally-finite.md)
  and [local countability](../properties/locally-countable.md).
* [Coherence](../properties/coherent.md).

## Proof

The three covering properties pass to closed subspaces and are
preserved by adjoining finitely many points. The local properties
pass to subspaces. Conversely, a small open neighbourhood in $X$
extends to an open neighbourhood in $Y$ by adjoining the finite
open set $Y\setminus X$. This set is itself a neighbourhood of each
of its points.

For every $K\subseteq Y$, compactness of $K$ is equivalent to
compactness of $K\cap X$, again by closedness and the finite
remainder. A saturated subset of $Y$ restricts to a saturated subset
of $X$. Conversely, a saturated subset of $X$ extends to a saturated
subset of $Y$ by adjoining $Y\setminus X$, since we can extend
each open set in an intersection in this way. Testing compactness
of intersections in either space now gives the same answer.
