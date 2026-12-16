---
name: Doubling a weak Hausdorff space along a thin set
kind: general
concerns: {properties: [weak-hausdorff, compact, t2]}
status: lean
lean: TopologyByExample.EvaluationGlue.glued_weak
---
## Statement

Let $Y$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $S\subseteq Y$ meets each continuous image of a compact
Hausdorff space in a finite set. Then the quotient obtained by
identifying the two copies of each point of $S$ in $Y\sqcup Y$
is weak Hausdorff.

## Proof

Write $q$ for the projection from the quotient to $Y$. For
a continuous map $f$ from a compact Hausdorff space $K$ into the
quotient, $T=q(f(K))$ is closed and $T\cap S$ is finite, hence
closed since $Y$ is [$T_1$](weak-hausdorff-implies-t1.md).

In each copy, the part over $T$ is closed in the quotient.
Indeed its traces on the two copies are $T$ and $T\cap S$.
Its inverse image under $f$ is therefore closed in $K$ and so
compact Hausdorff. Applying $q\circ f$ to this inverse image
gives a closed subset of $Y$. This is the trace of $f(K)$ on
the chosen copy. Both traces are closed, so $f(K)$ is closed. $\blacksquare$
