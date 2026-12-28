---
name: The eighteenth power of the Euler characteristic
order: 3
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.euler
---
## Statement

The Euler characteristic of $E$ is
$$
\chi(E)=\chi(M)^{18}
=\bigl(2+\dim_{\mathbb Q}H_2(M;\mathbb Q)\bigr)^{18}.
$$

## Proof

In the [product cell structure](../cw-complex.md) of the fibre
$M^L$, the sign of a cell is the product of the signs of its
seventeen factors, since the dimensions add. The alternating cell
sum is therefore $\chi(M)^{17}$. The
[flat bundle formula](../../../theorems/flat-bundle-euler.md)
contributes one further factor of
[$\chi(M)$](../../triangle-fibre-product-manifold/euler-characteristic-zero.md). $\blacksquare$
