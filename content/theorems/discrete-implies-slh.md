---
name: Discrete spaces are strongly locally homogeneous
kind: implication
hypotheses:
- discrete
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.discrete_slh
---
## Statement

Every [discrete](../properties/discrete.md) space is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Every point has the singleton $\{x\}$ as an open neighbourhood contained in any open neighbourhood of $x$, and the identity fixes its complement. $\blacksquare$
