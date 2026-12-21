---
name: A homotopy unit under local relative compactness
kind: implication
hypotheses: [normal, cozero-complemented, has-isolated-point, locally-relatively-compact, open-path-components]
conclusion: h-space
status: lean
lean: TopologyByExample.IsolatedUnit.of_local
---
## Statement

A [normal](../properties/normal.md), [cozero complemented](../properties/cozero-complemented.md),
[locally relatively compact](../properties/locally-relatively-compact.md)
space with [open path components](../properties/open-path-components.md)
and an [isolated point](../properties/has-isolated-point.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

The isolated point $p$ has a closed compact neighbourhood. The closure of $\{p\}$ is
a closed subset of this neighbourhood and hence compact. Apply the
[compact closure criterion](isolated-cozero-compact-closure-h-space.md).
$\blacksquare$
