---
name: Homogeneous rigid spaces have at most one point
kind: implication
hypotheses:
- homogeneous
- rigid
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_rigid_subsingleton
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [rigid](../properties/rigid.md) space [has at most one point](../properties/subsingleton.md).

## Proof

For any $x, y \in X$, homogeneity provides an autohomeomorphism sending $x$ to $y$, and rigidity forces it to be the identity, so $x = y$. $\blacksquare$
