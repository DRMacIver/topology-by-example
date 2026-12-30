---
name: 'Cellularity of products is controlled by finite subproducts'
kind: general
concerns:
  properties: [countable-chain-condition]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.MeasureInterval.cellularity_product
---
## Statement

The *cellularity* of a space is the supremum of the cardinalities of
its families of pairwise disjoint nonempty open sets. Let $\kappa$ be
an infinite cardinal. A product $\prod_{i\in I} X_i$ of nonempty
spaces has cellularity at most $\kappa$ if and only if every finite
subproduct does.

## Proof

*From finite subproducts to the product.* Suppose there are
$\kappa^+$ pairwise disjoint nonempty open sets. In each choose a
nonempty basic box, and let $F_a$ be the finite set of coordinates
restricted by box $a$. Since $\kappa^+$ is regular and uncountable,
the [$\Delta$-system lemma](finite-delta-system.md) gives
$\kappa^+$ of these supports meeting pairwise in one finite root $R$.

The corresponding boxes project to nonempty open sets on $R$.
These projections are pairwise disjoint. Indeed, a common point
of two projections could be extended to both boxes by satisfying
the remaining restrictions separately, since their supports outside
$R$ are disjoint. This would contradict disjointness in the full
product. We now have a disjoint family of size $\kappa^+$ in a
finite subproduct, a contradiction.

*From the product to finite subproducts.* Each projection is a
continuous surjection since all factors are nonempty. Inverse
images preserve disjointness, openness and nonemptiness. $\blacksquare$

Taking $\kappa=\aleph_0$ and all factors equal, a space with the
[countable chain condition](../properties/countable-chain-condition.md)
in every finite power has it in every power.
