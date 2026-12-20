---
name: Sums and products have the same games for simultaneous targets
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.sum_iff_prod
concerns:
  properties: [k-lindelof, k-menger, k-rothberger, omega-lindelof, omega-menger, omega-rothberger]
  operators: [sum, product]
---
## Statement

Suppose $X$ and $Y$ are nonempty. For finite targets, and also for
compact targets, the [disjoint sum](../operators/sum.md) $X\sqcup Y$
and the [product](../operators/product.md) $X\times Y$ give the second
player exactly the same winning [observation rules](scheduled-upper-vietoris.md)
for each response size.

## Proof

*From sum to product.* Use the [two traces of a target](target-games-sum.md)
and then [form rectangles](target-games-product.md).

*From product to sum.* Take [projections](target-games-product.md), using
nonemptiness to enlarge any empty coordinate, then
[reassemble each pair](target-games-sum.md). $\blacksquare$
