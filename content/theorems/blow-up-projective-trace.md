---
name: A geometric sum for Lefschetz numbers on blow-ups
kind: general
concerns: {properties: [fixed-point-property, euler-characteristic-zero, rationally-acyclic]}
status: lean
lean: TopologyByExample.BlowUp.number
---
## Statement

Let $M$ be compact Hausdorff and locally homeomorphic to
$\mathbb R^{2n}$ with $n\ge 1$. Let $B$ be its
[blow-up](blow-up-side.md) in complex dimension $n$. Suppose
$B$ is path connected with the rational homology of
$\mathbb{CP}^n$. For every continuous $f:B\to B$ one has
$$
L(f)=1+t+\cdots+t^n,\qquad
t=\operatorname{tr}\bigl(f_*\mid H_2(B;\mathbb Q)\bigr).
$$

## Proof

Write $p:B\to\mathbb{CP}^n$ for the side projection. The two
open sets where $p$ and [blow-down](blow-up-down.md) are
homeomorphisms cover $B$. Its charts therefore have real
dimension $2n$. Since $p$ is a homeomorphism over the nonempty
open complement of $o$ and $H_{2n}(B;\mathbb Q)\ne0$,
[local degree](manifold-local-degree-isomorphism.md) gives
an isomorphism on top rational homology.

Through degree $2n-2$ the hyperplane inclusion
$\mathbb{CP}^{n-1}\hookrightarrow\mathbb{CP}^n$ induces an
isomorphism by the [cell structure](../families/complex-projective-spaces/values/cw.md).
It factors through $p$ by including the exceptional fibre in
$B$. Thus $p_*$ is surjective on all the required generators.
Apply [the projective Lefschetz formula](projective-lefschetz-transfer.md).
$\blacksquare$
