---
name: Nontrivial point stabilizers in Hausdorff spaces with half-space charts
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

Otherwise, by the [chart construction](locally-euclidean-half-space-t2-abelian-implies-discrete.md)
there is a point $x$ with a positive-dimensional Euclidean chart,
and a homeomorphism $f$ moving $x$. Both $x$ and $f(x)$ have such
charts. Choose one of them distinct from $y$. The same construction
moves this point by a homeomorphism supported in the open complement
of $\{y\}$. This gives a nonidentity homeomorphism fixing $y$.
$\blacksquare$
