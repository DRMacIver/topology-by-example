---
name: Strongly 2-homogeneous spaces are bihomogeneous
kind: implication
hypotheses:
- strongly-2-homogeneous
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) space is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Given $x, y \in X$, if $x = y$ the identity works; if $x \ne y$, strong 2-homogeneity provides an autohomeomorphism mapping the ordered pair $(x, y)$ to $(y, x)$. $\blacksquare$
