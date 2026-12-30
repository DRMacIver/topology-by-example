---
name: A countable dense retract in a marked sum
kind: general
concerns: {properties: [closed-retracts, separable, hyperconnected]}
status: lean
lean: TopologyByExample.SectionSum.not_closed_retracts
---
## Statement

If $K$ has at least two points, then the marks form a proper dense
retract of the [marked sum](section-sum-density.md) $X(p,a)$.
Consequently $X(p,a)$ fails to have
[closed retracts](../properties/closed-retracts.md).

## Proof

Map each row to its own mark. The preimage of any nonempty open set
is a union of rows indexed by a member of $p$, hence open. This map
fixes all the marks and misses some other point. Since the marks are
dense, the retract is not closed. $\blacksquare$
