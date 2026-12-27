---
name: 'Dense countable character from the weights of countable closures'
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.dense_countable_character_of_closure_weight_lt_covering
concerns:
  properties: [compact, t2, countable-tightness, first-countable]
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[Hausdorff](../properties/t2.md) with
[countable tightness](../properties/countable-tightness.md).
Suppose the closure of every countable set has weight less than
$\operatorname{cov}(\mathcal M)$. Then the points of countable
character are dense in $X$.

## Proof

Take a nonempty closed $G_\delta$ set $K$ inside any prescribed
nonempty open set, using a continuous real function. Within $K$ find
[a nonempty closed $G_\delta$ set $H$ contained in the closure of
a countable set](closed-gdelta-countable-hull.md). The weight of $H$
is at most the weight of that closure. The compact Hausdorff space
$H$ also inherits countable tightness, and therefore has
[countable $\pi$-character](compact-t2-countable-tightness-implies-countable-pi-character.md).
By the [weight bound](countable-character-below-meagre-covering.md)
some point has countable character in $H$.
[Lift its local base](countable-character-gdelta-subspace.md)
first to $K$ and then to $X$. $\blacksquare$
