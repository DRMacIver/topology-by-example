---
name: A nontrivial stabilizer requires three points
kind: implication
hypotheses: [~empty-space-property, nontrivial-point-stabilizers]
conclusion: at-least-three-points
status: lean
lean: TopologyByExample.PointStabilizers.three_of_nontrivial
---
## Statement

A [nonempty](../properties/empty-space-property.md) space with
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md)
has [at least three points](../properties/at-least-three-points.md).

## Proof

Choose $x$ and a nonidentity homeomorphism $g$ fixing $x$. Choose $y$
with $g(y)\ne y$. Then $y\ne x$ and by injectivity $g(y)\ne g(x)=x$,
so $x,y,g(y)$ are distinct. $\blacksquare$
