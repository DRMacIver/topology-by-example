---
name: "Detecting the vanishing of a homology class on a compact subspace"
kind: general
concerns: {properties: [weak-hausdorff, compact, t2]}
status: lean
lean: TopologyByExample.compact_homology_support
---
## Statement

Let $A$ be compact Hausdorff, $X$ [weak Hausdorff](../properties/weak-hausdorff.md)
and $f:A\to X$ continuous. Suppose $v\in H_n(A;R)$ satisfies
$f_*v=0$ in singular homology with coefficients in a commutative ring $R$.
There is a closed compact Hausdorff subspace $K$ of $X$ containing $f(A)$
such that the map $A\to K$ already sends $v$ to zero.

## Proof

Represent $v$ by a cycle $z$ and choose a chain $c$ in $X$ with
$\partial c=f_\# z$. Take $K$ to be the union of $f(A)$ and the images
of the finitely many singular simplices in $c$. This is the continuous
image of the disjoint union of $A$ and finitely many standard simplices.
That union is compact Hausdorff. Consequently $K$ is closed in $X$ and
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md).

Each simplex of $c$ factors through $K$. The boundary equation still
holds in $K$, since inclusion is injective on singular simplices and
hence on the free modules of chains. Thus the cycle already bounds in $K$. $\blacksquare$
