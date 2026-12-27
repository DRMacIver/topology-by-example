---
name: 'Closed discrete star selections at countable extent'
kind: general
concerns:
  properties: [t1, countable-extent, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.closed_discrete_selection
---
## Statement

In a [T₁](../properties/t1.md) space $X$ of
[countable extent](../properties/countable-extent.md), each open cover
$\mathcal U$ admits a countable closed discrete set $D$ whose
[star](../properties/strongly-star-lindelof.md) is $X$.

## Proof

Choose [a set $D$ with full star](separated-star-selection.md) meeting
each cover member at most once. The cover isolates the points of $D$
in $D$. If $x\notin D$, a cover member containing $x$ can be made
disjoint from $D$ by removing at most one point. The result is still
open by the T₁ property, so $D$ is closed. Countable extent now
makes $D$ countable. $\blacksquare$
