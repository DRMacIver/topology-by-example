---
name: A countability bound for points without disjoint ambient neighbourhoods
kind: general
concerns:
  properties: [hereditarily-paracompact, has-countable-dispersion-set, countable]
status: lean
lean: TopologyByExample.MonotoneLight.countable_of_contact
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If any two open sets meeting a subset $B$ of $X$ meet one another, then
$B$ is [countable](../properties/countable.md).

## Proof

The subspace $B$ is [Noetherian](pairwise-contact-hereditarily-paracompact.md).
Intersect the dispersion set with $B$ to get a countable dispersion
set in $B$. Such a [Noetherian space is countable](noetherian-has-countable-dispersion-set-implies-countable.md).
$\blacksquare$
