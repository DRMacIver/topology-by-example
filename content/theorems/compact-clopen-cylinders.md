---
name: 'Finite supports of compact clopen sets'
kind: general
concerns:
  properties: [compact, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopen_of_finite_support
---
## Statement

Every compact clopen subset $U$ of $X^I$ is the inverse image of a
clopen subset of $X^F$ for some finite $F\subseteq I$, under the
coordinate projection.

## Proof

The empty set uses no coordinates. Otherwise cover $U$ by basic
open cylinders contained in $U$ and reduce to a finite subcover.
Let $F$ be the union of their finite supports. Membership in $U$
depends only on coordinates in $F$. Fix a point of $U$ and use its
values outside $F$ to extend each element of $X^F$. The inverse
image of $U$ under this continuous extension map is the desired
clopen set. $\blacksquare$
