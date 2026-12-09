---
name: 'T₁ spaces are $T_D$'
kind: implication
hypotheses: [t1]
conclusion: t-d
status: lean
lean: TopologyByExample.tdSpace_of_t1Space
---
## Statement

Every [T₁](../properties/t1.md) space is [$T_D$](../properties/t-d.md).

## Proof

In a T₁ space every singleton $\{x\}$ is closed, and therefore equals $X \cap \{x\}$, the intersection of an open set and a closed set. $\blacksquare$
