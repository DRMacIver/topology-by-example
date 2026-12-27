---
name: Small diagonal and a generic point
kind: implication
hypotheses: [has-generic-point, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_generic
---
## Statement

Every space with a [small diagonal](../properties/small-diagonal.md) and a [generic point](../properties/has-generic-point.md)
is [countable](../properties/countable.md).

## Proof

For a generic point $p$ and any other point $x$ we have $x\in\overline{\{p\}}$.
Thus all points except possibly $p$ lie in the
[countable set of endpoints of nontrivial specialisations](small-diagonal-support.md). $\blacksquare$
