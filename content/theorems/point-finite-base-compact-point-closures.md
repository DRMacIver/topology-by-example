---
name: "Compact closures of points under a point-finite base"
kind: general
concerns: {properties: [point-finite-base, compact]}
status: lean
lean: TopologyByExample.HasPointFiniteBase.compact_closure
---
## Statement

In a space with a [point-finite base](../properties/point-finite-base.md)
the closure of each singleton is [compact](../properties/compact.md).

## Proof

Every basic open set meeting $\overline{\{x\}}$ contains $x$.
Thus only finitely many basic open sets meet this closure.
For an open cover of the closure, choose for each such basic open set
one cover member containing it whenever possible. These choices
cover $\overline{\{x\}}$, since each point in it has a basic neighbourhood
inside a cover member. $\blacksquare$
