---
name: Compact Hausdorff images meet few evaluation points
kind: general
concerns: {properties: [weak-hausdorff, countable, compact, t2]}
status: lean
lean: TopologyByExample.EvaluationGlue.meets
---
## Statement

Let $V$ be a countable non-Hausdorff
[weak Hausdorff](../properties/weak-hausdorff.md) space.
In $Y=V^{V^{\mathbb N}}$ put $e_n(g)=g(n)$.
Every continuous image in $Y$ of a compact Hausdorff space
contains only finitely many $e_n$.

## Proof

If the image contained infinitely many evaluation points, one
could choose $g:\mathbb N\to V$ taking every value of $V$ on
their indices. Projection to that coordinate would give a
continuous surjection from a compact Hausdorff space to $V$,
making $V$ [Hausdorff](weak-hausdorff-compact-hausdorff-image.md). $\blacksquare$
