---
name: Testing retractions on compact Hausdorff domains
kind: general
concerns: {properties: [compact, t2, aspherical, weakly-contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.test_bijective
---
## Statement

Let $r:X\to Y$ and $i:Y\to X$ be continuous with $r\circ i=1_Y$.
Suppose that for every continuous map $f:K\to X$ on a compact
Hausdorff space, $f$ is homotopic to $i\circ r\circ f$. Then $r$
induces isomorphisms on all positive homotopy groups at all basepoints.

## Proof

Represent a class at $x$ by a map of a sphere with a chosen basepoint.
A free homotopy from this map to its composite with $i\circ r$ moves
the basepoint along a path from $x$ to $i(r(x))$. The change of
basepoint isomorphism along this path takes the original class to
the class of the composite. If $r$ kills the class, the composite is
trivial, so the original class is trivial as well.

At a point of $i(Y)$ the induced homomorphism is surjective since it
has a section. For any $x\in X$, the hypothesis applied to the
one-point domain gives a path from $x$ to $i(r(x))$. Change of
basepoint along this path and along its image under $r$ commutes
with the induced homomorphism. Hence it is surjective at $x$ as well.
$\blacksquare$
