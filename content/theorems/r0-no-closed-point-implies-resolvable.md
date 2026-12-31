---
name: R₀ spaces without closed points are resolvable
kind: implication
hypotheses: [r0, ~has-closed-point]
conclusion: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.of_r0_noClosed
---
## Statement

Every [R₀](../properties/r0.md) space without
[closed points](../properties/has-closed-point.md) is
[resolvable](../properties/resolvable.md).

## Proof

Group together points with the same open neighbourhoods. For each $x$,
every point of $\overline{\{x\}}$ has the same open neighbourhoods as
$x$ by the [R₀ axiom](../properties/r0.md). Since $\{x\}$ is never
closed, each equivalence class has at least two points.

Choose one point from each class. Every nonempty open set contains a
whole class, so it meets both the set of chosen points and its
complement. $\blacksquare$
