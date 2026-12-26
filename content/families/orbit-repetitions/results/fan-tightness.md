---
name: 'Uncountable tightness of the cone'
status: lean
lean: TopologyByExample.OrbitRepetition.fan_not_countablyTight
order: 25
---
## Statement

For uncountable $J$, the cone $F_J$ lacks countable tightness.

## Proof

The level of height one is a copy of $\{0,1\}^J$. In this level the
point with all bits one lies in the closure of the points with finite
support, because a basic neighbourhood restricts only finitely many
bits. The union of the supports of any countable collection of such
points is countable. Requiring bit one at an index outside that union
excludes the entire collection. The same failure holds in the cone
since closure in a subspace is the intersection with ambient closure. $\blacksquare$
