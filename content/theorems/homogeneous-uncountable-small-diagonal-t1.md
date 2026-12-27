---
name: Homogeneity and small diagonals
kind: implication
hypotheses: [homogeneous, small-diagonal, ~countable]
conclusion: t1
status: lean
lean: TopologyByExample.SmallDiagonal.t1_of_homogeneous
---
## Statement

Every uncountable [homogeneous](../properties/homogeneous.md)
space with a [small diagonal](../properties/small-diagonal.md) is [T₁](../properties/t1.md).

## Proof

Otherwise there are distinct $x,y$ with $y\in\overline{\{x\}}$.
A homeomorphism carrying $x$ to an arbitrary point carries $y$ to
a different point in its closure. Thus every point occurs in
a [nontrivial specialisation](small-diagonal-support.md), contradicting
uncountability. $\blacksquare$
