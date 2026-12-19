---
name: Products of separable spaces satisfy the countable chain condition
kind: general
concerns:
  properties: [separable, countable-chain-condition]
status: lean
lean: TopologyByExample.ccc_pi_of_separable
---
## Statement

Every product of [separable](../properties/separable.md) spaces satisfies
the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

If the product is empty, it has no nonempty open sets. Otherwise, for
each factor $Y_i$ choose a map $d_i:\mathbb N\to Y_i$ with dense range.
The product map
$$
  \mathbb N^I\longrightarrow\prod_{i\in I}Y_i,\qquad
  u\longmapsto(d_i(u_i))_{i\in I}
$$
is continuous for the discrete topology on $\mathbb N$. Its range is
dense since meeting a nonempty basic open set requires choosing values
at only finitely many coordinates. Thus the inverse images of a pairwise
disjoint family of nonempty open sets are again pairwise disjoint,
nonempty and open. They are distinct and form a countable family by
the [countable chain condition for powers of the discrete naturals](discrete-naturals-power-ccc.md).
$\blacksquare$
