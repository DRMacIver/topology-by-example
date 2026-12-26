---
name: '$\mathfrak b=\aleph_1$ implies $\mathfrak t=\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.towerNumber_eq_of_boundingNumber_eq
axiom_implication:
  hypothesis: bounding-number-aleph-one
  conclusion: tower-number-aleph-one
---
## Statement

If the [bounding number is $\aleph_1$](../axioms/bounding-number-aleph-one.md),
then the [tower number is $\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

The tower number is [uncountable](tower-number-uncountable.md) and
[at most the bounding number](tower-number-le-bounding-number.md). Thus
$\aleph_1\leq\mathfrak t\leq\mathfrak b=\aleph_1$. $\blacksquare$
