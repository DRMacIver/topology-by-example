---
name: 'The homeomorphism induced on points with small circles'
kind: general
concerns: {properties: [normal, t2, dim-at-most-one, contractible]}
status: lean
lean: TopologyByExample.circleAccumulationHomeomorph
---
## Statement

In a Hausdorff space $X$ let $W(X)$ consist of points with an embedded circle in
every neighbourhood. Let $X,Y$ be normal Hausdorff spaces of dimension
at most one. A homotopy equivalence $f:X\to Y$ restricts to a
homeomorphism $W(X)\to W(Y)$, whose inverse is the restriction of
any homotopy inverse of $f$.

## Proof

Take a homotopy inverse $g$. Since $gf$ is homotopic to the identity,
it [fixes each point of $W(X)$](small-circles-homotopies.md).
Likewise $fg$ fixes $W(Y)$ pointwise.

Suppose $x\in W(X)$ and $V$ is a neighbourhood of $f(x)$ containing no
embedded circle. Pick an embedded circle $e:S^1\to f^{-1}(V)$.
The image of $fe$ is compact, connected, metrizable and
[locally connected](compact-locally-connected-image.md), as a Hausdorff
continuous image of a circle. It is
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md)
and contains no circle, so it is
[contractible](no-circle-contraction.md). Then $fe$ is nullhomotopic,
and so is $gfe$, which is homotopic to $e$ as a map into $X$.
But the inverse parametrisation of $e$ extends to a
[circle-valued map on $X$](circle-extension-dimension-one.md).
Composing gives a nullhomotopy of the identity of $S^1$, a contradiction.
Thus $f(W(X))\subseteq W(Y)$. Applying the same argument to $g$ gives
the reverse inclusion for the images and proves that the restrictions
are continuous inverses. $\blacksquare$
