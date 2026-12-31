---
name: Fixed-point-free isotopies of triangulated three-manifolds
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.Triangulation.motion_of_three
---
## Statement

If $X$ has a [triangulation](../glossary/simplicial-complex.md) and every
point of $X$ has an open neighbourhood homeomorphic to an open subset
of $\mathbb R^3$, then $X$ admits an isotopy $H_t$ from the identity
such that $H_t(x)\ne x$ for all $x\in X$ and $0<t\le1$.

## Proof

An *isotopy from the identity* consists of homeomorphisms $H_t$ for
$0\le t\le1$ with $H_0$ the identity, such that both $H_t(x)$ and
$H_t^{-1}(x)$ are continuous in $(t,x)$.

Write the triangulation as $e\colon |K|\to X$. Composing charts with
$e$ gives three-dimensional charts on $|K|$. By the
[vertex link criterion](simplicial-three-manifold-links.md), $K$ is
locally finite and its vertex links satisfy the two-sphere conditions.
The [isotopy obtained by pairing simplices](simplicial-three-manifold-slide.md)
therefore moves every point of $|K|$ at each positive time.
Conjugating by $e$ gives the required isotopy on $X$. $\blacksquare$

In particular $H_1$ witnesses the failure of the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
Neither compactness nor connectedness is required.
