---
name: A homotopy unit under two pointwise covering conditions
kind: implication
hypotheses: [normal, cozero-complemented, has-isolated-point, meta-lindelof, countably-metacompact, open-path-components]
conclusion: h-space
status: lean
lean: TopologyByExample.IsolatedUnit.of_meta
---
## Statement

A [normal](../properties/normal.md), [cozero complemented](../properties/cozero-complemented.md)
space with [open path components](../properties/open-path-components.md) and an
[isolated point](../properties/has-isolated-point.md) admits an
[H-space structure](../properties/h-space.md) if it is both
[meta-Lindelöf](../properties/meta-lindelof.md) and
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $K$ be the closure of an isolated point $p$. Extend any cover of $K$
by ambient open sets to a cover of the space by adding the complement of
$K$. Take a point-countable open refinement. Every member meeting $K$
contains $p$, so countably many suffice to cover $K$. Pass back to their
containing sets in the original cover.

Add the complement of $K$ again and take a point-finite open refinement
of this countable cover. Now only finitely many members meet $K$. This
gives a finite subcover, so the
[compact closure criterion](isolated-cozero-compact-closure-h-space.md)
applies. $\blacksquare$
