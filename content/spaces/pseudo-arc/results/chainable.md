---
name: Arbitrarily fine chain covers
status: lean
lean: TopologyByExample.PseudoArcConstruction.chainable
---
## Statement

For every $\varepsilon>0$, a finite open chain in the plane covers $P$
and has mesh less than $\varepsilon$.

## Proof

Choose a stage with metric crookedness bound $\varepsilon/2$.
Taking its two endpoint links equal in the crookedness condition bounds
all pairwise distances in that link by $\varepsilon/2$. Its diameter is
therefore at most $\varepsilon/2<\varepsilon$. Intersect all links with $P$.
They form a finite relatively open cover of $P$; nonadjacent members remain
disjoint, and their diameters are less than $\varepsilon$. $\blacksquare$
