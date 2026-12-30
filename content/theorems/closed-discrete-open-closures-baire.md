---
name: 'Closed discrete sets in countably metacompact Baire spaces'
kind: general
concerns:
  properties: [countably-metacompact, countable-pi-weight, baire]
status: lean
lean: TopologyByExample.LineBridges.ClosureTests.not_countably_metacompact
---
## Statement

Let $X$ be a nonempty [Baire](../properties/baire.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
If $X$ is [countably metacompact](../properties/countably-metacompact.md),
then for each closed discrete $F\subseteq X$ there is a nonempty
open $U$ such that $\overline U\cap F$ is finite.

## Proof

Suppose each such intersection is infinite. As in the
[dimension argument](closed-discrete-open-closures-dimension.md),
select pairwise disjoint $A_n\subseteq F$ for $n\in\mathbb N$,
each meeting the closure of every nonempty open set. The same
construction works with countably many colours because the
pairs consisting of a colour and a member of the $\pi$-base
are still countable.

The tails $F_n=\bigcup_{i\ge n}A_i$ are closed since $F$ is closed
discrete. They decrease to the empty set. By countable metacompactness
they have [open supersets](countably-metacompact-decreasing-closed-sets.md)
$V_n\supseteq F_n$ with empty intersection. Every $V_n$ is dense,
since it contains $A_n$ and hence meets the closure of every
nonempty open set. This contradicts the Baire property. $\blacksquare$
