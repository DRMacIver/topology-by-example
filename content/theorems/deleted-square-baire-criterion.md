---
name: A matching criterion for functionally countable deleted squares
kind: general
concerns:
  properties: [t2, baire]
status: lean
lean: TopologyByExample.DeletedSquare.countable_range_iff_of_baire
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[Baire](../properties/baire.md) space with a point $p$ all of whose
neighbourhoods have countable complement. Every continuous real
function on the deleted square $\{(x,y)\in X^2:x\ne y\}$ has countable
range if and only if every uncountable matching of isolated points
accumulates somewhere off the diagonal. Here a matching consists of
pairs $(x_i,y_i)$ with $x_i\ne y_i$, all $x_i$ distinct and all $y_i$
distinct.

## Proof

If $X$ is countable the two assertions are automatic. Otherwise
$p$ is nonisolated. The [isolated points are dense](baire-cocountable-point-dense-isolated.md),
so we may apply the [criterion for a dense set of isolated points](deleted-square-matching-criterion.md).
$\blacksquare$
