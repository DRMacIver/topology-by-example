---
name: One additional free generator
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.pi
order: 1
---
## Statement

For any $z\in T$ and $x\in|P|$,
$$
\pi_1(T,z)\cong\pi_1(|P|,x)\ast\mathbb Z.
$$

## Proof

The [projection onto the first face](../../../theorems/blow-up-around-group.md)
identifies the fundamental group of $M$ with that of $|P|$.
Both spaces are path connected. The group of the sphere product
is the product of those of the two spheres, by taking paths
and homotopies coordinatewise. Since $d-1\ge3$, only the
[circle group](../../../spaces/circle/results/fundamental-group.md)
contributes. The manifold $M$ is [homogeneous](../../manifold-products/values/homogeneous.md).
The [free product calculation](../../../theorems/blow-up-sphere-product-group.md)
now gives the formula. $\blacksquare$
