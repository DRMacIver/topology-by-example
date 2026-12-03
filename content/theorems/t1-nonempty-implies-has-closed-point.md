---
name: Every nonempty T₁ space has a closed point
kind: implication
hypotheses: [t1]
conditions: [nonempty]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_t1Space
---
## Statement

Every nonempty [T₁](../properties/t1.md) space
[has a closed point](../properties/has-closed-point.md).

## Proof

Pick any point $x \in X$; since $X$ is T₁, the singleton $\{x\}$ is closed.
