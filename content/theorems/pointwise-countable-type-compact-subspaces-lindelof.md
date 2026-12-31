---
name: 'First countability from hereditary Lindelöfness on compact subspaces'
kind: general
concerns:
  properties: [r1, pointwise-countable-type, compact, hereditarily-lindelof, first-countable]
status: lean
lean: TopologyByExample.Alpha.first_of_type
---
## Statement

Let $X$ be an [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md).
If each [compact](../properties/compact.md) subspace of $X$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
then $X$ is [first countable](../properties/first-countable.md).

## Proof

First suppose $X$ is Hausdorff. Fix $x$ and choose a compact set $K$
containing $x$ with a countable outer base of open sets. Their
intersection is $K$, since the complement of any point outside
$K$ is a neighbourhood of $K$. For each $y\in K\setminus\{x\}$ take
disjoint open neighbourhoods $U_y$ of $x$ and $V_y$ of $y$. Countably
many $V_y$ cover $K\setminus\{x\}$. Intersect the corresponding $U_y$
and the members of the outer base to obtain $\{x\}$. Thus every
point is $G_\delta$, and [pointwise countable type gives first
countability](pointwise-countable-type-gdelta-points-first-countable.md).

In general the Kolmogorov quotient is Hausdorff. Every open set
upstairs is the inverse image of an open set downstairs. Thus a
compact witness and its outer base descend to the quotient, and
first countability lifts back. The inverse image of a compact subset
of the quotient is compact, by the same correspondence of open
covers. Every subspace of that compact subset is therefore a
continuous image of a Lindelöf space. Apply the Hausdorff case.
$\blacksquare$
