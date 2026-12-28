---
name: The fundamental group after adding a sphere product and blowing up
kind: general
concerns: {properties: [compact, t2, homogeneous, connected, simply-connected]}
status: lean
lean: TopologyByExample.BlowUp.Handle.freeProduct
---
## Statement

In the [comparison of blow-ups](blow-up-sphere-product-homology.md),
let $X$ also be connected and homogeneous and let $n\ge2$. Thus
$k,l$ are positive with $k+l=2n$, the connected sum $C$ joins
$X$ to $S^k\times S^l$, and $T$ is the blow-up of a marked cell
in the cylinder. For any $z\in T$, $x\in X$, $y\in S^k\times S^l$,
$$
\pi_1(T,z)\cong\pi_1(X,x)\ast\pi_1(S^k\times S^l,y).
$$

## Proof

Homogeneity carries the open cell to give Euclidean charts
throughout $X$. Thus $X$ is locally path connected and, being
connected with a nonempty open cell, path connected.
The punctured space is path connected. Indeed, a path from
any point to the centre enters the punctured open cell before
it first reaches the centre, and that punctured cell is path
connected. Radial deformation gives path connectedness of the
complement of the open cell. On the product side the complement
is a path connected wedge of spheres. The
[connected sum formula](connected-sum-free-product.md) therefore
gives the stated group for $C$.

The two punctured summands supply open charts covering $C$,
and $C$ is compact and path connected. Puncturing it at the
centre of the marked cell again leaves a path connected space.
The [blow-down](blow-up-down.md) identifies its preimage with
this space, and every point of the exceptional divisor can be
joined to the preimage along a radius. Thus $T$ is path connected.
Now [blow-down induces an isomorphism](blow-up-fundamental-group.md)
on fundamental groups. $\blacksquare$
