---
name: A closed point of an ultraconnected space is focal
kind: implication
hypotheses: [ultraconnected, has-closed-point]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.HasFocalPoint.of_ultraconnected_closed
cross_ids:
  pi-base: [T000632]
---
## Statement

Every ultraconnected space with a closed point has a focal point.

## Proof

If $p$ is closed, its singleton must meet the closure of each
singleton $\{x\}$. Thus $p$ belongs to every such closure and is focal. $\blacksquare$
