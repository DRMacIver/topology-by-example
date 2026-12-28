---
name: When a free product of fundamental groups is finite
kind: general
concerns: {properties: [path-connected, finite-fundamental-group, simply-connected]}
status: lean
lean: TopologyByExample.FreeProductGroup.finite
---
## Statement

Let $X,Y,Z$ be path connected spaces with respective points $x,y,z$
and suppose
$$
\pi_1(Z,z)\cong\pi_1(X,x)\ast\pi_1(Y,y).
$$
Then $Z$ has [finite fundamental group](../properties/finite-fundamental-group.md)
if and only if one of $X,Y$ is [simply connected](../properties/simply-connected.md)
and the other has finite fundamental group.

## Proof

*One factor is trivial and the other finite.* The free product
is the finite factor.

*The free product is finite.* If both factors were nontrivial,
choose a nonidentity letter $a$ from the first and $b$ from the
second. All positive powers of $ab$ are nonempty
[reduced words](free-product-abelian-fundamental-group.md),
so $ab$ has infinite order. Thus one factor is trivial and the
other is the finite free product. In both directions, path
connectedness gives isomorphic groups at all basepoints.
$\blacksquare$
