---
name: Hausdorff spaces with half-space charts and at least three points have nontrivial point stabilizers
kind: implication
hypotheses: [locally-euclidean-half-space, t2, at-least-three-points]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.LocalModels.Variable.nontrivial_stabilizers
---
## Statement

A [Hausdorff](../properties/t2.md) space that is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
and has [at least three points](../properties/at-least-three-points.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Fix $y$ in the space. If the space is discrete, transpose two points
other than $y$ and fix all the rest.

Otherwise a chart at a nonisolated point has positive dimension $n$. Its
image contains a point with positive last coordinate, so some point $x$ has
a neighbourhood homeomorphic to an open subset of $\mathbb R^n$. There is
[a homeomorphism $f$ moving $x$](euclidean-chart-point-moves.md). Both $x$ and $f(x)$ have such
charts. Choose one of them distinct from $y$. The same theorem
moves this point by a homeomorphism fixing everything outside the open
complement of $\{y\}$. This gives a nonidentity homeomorphism fixing $y$.
$\blacksquare$
