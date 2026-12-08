---
name: Homogeneous scattered spaces are discrete
kind: implication
hypotheses:
- homogeneous
- scattered
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_scattered_discrete
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [scattered](../properties/scattered.md) space is [discrete](../properties/discrete.md).

## Proof

The empty space is discrete; any nonempty scattered space has an isolated point, and homogeneity makes every point isolated. $\blacksquare$
