---
name: The Euler characteristic
order: 6
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.alternating
---
## Statement

The Euler characteristic satisfies
$$
\chi(E)=(2+b_2(B))(2+b_2(M))^{17}>1,
$$
where $b_2$ is the second rational Betti number.

## Proof

The [base](base.md) and the
[fibre factor](../../triangle-fibre-product-manifold/euler-characteristic-zero.md)
have Euler characteristics $2+b_2(B)$ and $2+b_2(M)$ respectively.
Each product cell of $M^L$ has dimension equal to the sum
of the dimensions of its factors, preserved by every permutation.
The [flat bundle formula](../../../theorems/flat-bundle-euler.md)
gives $\chi(E)=\chi(B)\chi(M^L)$. The alternating cell sum of a
finite product multiplies, giving the formula and the bound. $\blacksquare$
