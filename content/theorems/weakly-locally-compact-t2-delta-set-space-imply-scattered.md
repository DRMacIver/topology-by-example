---
name: "Compact neighbourhoods in Hausdorff $\\Delta$-spaces"
kind: implication
hypotheses: [weakly-locally-compact, t2, delta-set-space]
conclusion: scattered
status: lean
lean: TopologyByExample.DeltaSetSpace.scattered_of_weakly_locally_compact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[Hausdorff](../properties/t2.md) [$\Delta$-space](../properties/delta-set-space.md) is
[scattered](../properties/scattered.md).

## Proof

Given a nonempty subset $S$, take a compact neighbourhood $K$
of one of its points. Since $K$ is
[scattered](t2-delta-set-space-compact-subsets.md),
$S\cap\operatorname{int}K$ has an isolated point. It remains
isolated in $S$ since the interior of $K$ is open. $\blacksquare$
