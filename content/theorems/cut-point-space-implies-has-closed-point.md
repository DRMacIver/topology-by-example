---
name: 'Cut-point spaces have a closed point'
kind: implication
hypotheses: [cut-point-space]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.CutPointSpace.hasClosedPoint
cross_ids:
  pi-base: [T000639]
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) has a closed point.

## Proof

Suppose there were no closed point. For each point $p$, the two pieces of a separation of its complement have disjoint closures, since their intersection could only be the nonclosed singleton $\{p\}$ or the empty set. Connectedness forces their union to miss $p$, so $p$ is isolated. The space would then be discrete and nonempty, contradicting the absence of closed points. $\blacksquare$
