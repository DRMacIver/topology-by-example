---
name: Small diagonal and a focal point
kind: implication
hypotheses: [has-focal-point, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_focal
---
## Statement

Every space with a [small diagonal](../properties/small-diagonal.md) and a [focal point](../properties/has-focal-point.md)
is [countable](../properties/countable.md).

## Proof

For a focal point $p$ and any other point $x$ we have $p\in\overline{\{x\}}$.
Thus all points except possibly $p$ lie in the
[countable set of endpoints of nontrivial specialisations](small-diagonal-support.md). $\blacksquare$
