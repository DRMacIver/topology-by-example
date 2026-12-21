---
name: A homotopy unit in a submetacompact space with an isolated point
kind: implication
hypotheses: [normal, cozero-complemented, has-isolated-point, submetacompact, open-path-components]
conclusion: h-space
status: lean
lean: TopologyByExample.IsolatedUnit.of_submetacompact
---
## Statement

A [normal](../properties/normal.md), [cozero complemented](../properties/cozero-complemented.md),
[submetacompact](../properties/submetacompact.md) space with
[open path components](../properties/open-path-components.md) and an
[isolated point](../properties/has-isolated-point.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Let $K$ be the closure of an isolated point $p$. To a cover of $K$ by
ambient open sets add the complement of $K$. Submetacompactness gives an
open cover refining this cover and finite at $p$. Every member meeting
$K$ contains $p$. The finitely many such members give a finite subcover
of $K$ on passing back to the original cover. Apply the
[compact closure criterion](isolated-cozero-compact-closure-h-space.md).
$\blacksquare$
