---
name: Homogeneous spaces with an isolated point are discrete
kind: implication
hypotheses:
- homogeneous
- has-isolated-point
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that [has an isolated point](../properties/has-isolated-point.md) is [discrete](../properties/discrete.md).

## Proof

Transporting the open singleton of an isolated point by autohomeomorphisms shows that every singleton is open. $\blacksquare$
