---
name: T₁ spaces with dense isolated points are quasi-regular
kind: implication
hypotheses: [t1, dense-isolated-points]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_denseIsolated
---
## Statement

Every [T₁](../properties/t1.md) space with a
[dense set of isolated points](../properties/dense-isolated-points.md) is
[quasi-regular](../properties/quasi-regular.md).

## Proof

Each nonempty open set contains an isolated point. Its singleton is
open and, by T₁, closed. Thus the set contains the closure of a nonempty
open set. $\blacksquare$
