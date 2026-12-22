---
name: 'Spaces with at most three points and nontrivial point stabilizers are homogeneous'
kind: implication
hypotheses: [~at-least-four-points, nontrivial-point-stabilizers]
conclusion: homogeneous
status: lean
lean: TopologyByExample.SmallSpaces.homogeneous_of_stabilizers
---
## Statement

If a space [does not have at least four points](../properties/at-least-four-points.md) and has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md), then it is
[homogeneous](../properties/homogeneous.md).

## Proof

Let $X$ be the space. For every $a \in X$ there is a homeomorphism $e$ of $X$ with $e(a) = a$ and
$e(w) \neq w$ for some point $w$. Then $a$, $w$ and $e(w)$ are three distinct points, so they are
all the points of $X$. Since $e$ permutes $\{w, e(w)\}$ and moves $w$, it exchanges $w$ and $e(w)$.

Let $x \neq y$ be points of $X$. Then $X$ has a third point $a$, and the homeomorphism obtained for $a$
exchanges $x$ and $y$. $\blacksquare$
