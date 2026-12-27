---
name: Comparing blow-ups with and without a sphere product
kind: general
concerns: {properties: [torsion-free-homology, compact, t2, cw-complex]}
status: lean
lean: TopologyByExample.BlowUp.Handle.homology
---
## Statement

Let $X$ be compact Hausdorff with a
[characteristic ball for a blow-up](blow-up-side.md)
in complex dimension $n$. Write $B$ for this blow-up. For
positive $k,l$ with $k+l=2n$, form the
[connected sum](connected-sum-sphere-product-homology.md)
$C=X\mathbin{\#}(S^k\times S^l)$ with the same open cell and
centre on the first side. Suppose $C$ is a finite CW complex
with a [marked cell in the cylinder](connected-sum-cylinder-ball.md).
Write $T$ for the blow-up there. For any commutative coefficient
ring and every $j>0$,
$$
H_j(T)\cong H_j(S^l)\oplus H_j(S^k)\oplus H_j(B).
$$

## Proof

The [blow-up formula](blow-up-homology.md) gives
$H_j(T)\cong H_j(C)\oplus H_j(\mathbb{CP}^{n-1})$.
Insert the [sphere product splitting](connected-sum-sphere-product-homology.md)
for $H_j(C)$ and combine the last two summands by the same
blow-up formula for $B$. $\blacksquare$
