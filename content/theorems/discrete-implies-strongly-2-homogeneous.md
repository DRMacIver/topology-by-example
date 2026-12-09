---
name: Discrete spaces are strongly 2-homogeneous
kind: implication
hypotheses:
- discrete
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous
---
## Statement

Every [discrete](../properties/discrete.md) space is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

Every bijection of a discrete space is a homeomorphism, and the product of two transpositions maps any ordered pair of distinct points to any other. $\blacksquare$
