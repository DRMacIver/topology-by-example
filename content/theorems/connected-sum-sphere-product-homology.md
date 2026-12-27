---
name: Two homology generators from a sphere product
kind: general
concerns: {properties: [torsion-free-homology, compact, t2]}
status: lean
lean: TopologyByExample.CWConnectedSum.sphere_product_homology
---
## Statement

Let $k,l\ge1$ and let $X$ be a compact Hausdorff space
obtained by attaching a $(k+l)$-cell to a closed subspace.
Form the [connected sum](cw-connected-sum-decomposition.md)
with $S^k\times S^l$, using as characteristic map the product
of the quotient maps $D^i\to S^i$ collapsing their boundaries.
For any commutative coefficient ring and $j>0$,
$$
H_j\bigl(X\mathbin{\#}(S^k\times S^l)\bigr)
\cong H_j(S^l)\oplus H_j(S^k)\oplus H_j(X).
$$
This includes the cases $k=l$ and $\min(k,l)=1$.

## Proof

The complement of the open product cell is the wedge of the
two axes. It is path connected and its
[positive homology is the sum](wedge-positive-homology-sum.md)
of the groups of the two spheres under the inclusion maps.
The two projections of the product restrict to the identity
on the corresponding axis and a constant on the other. Thus
on positive homology they give a left inverse to the inclusion
of the wedge. Apply the [splitting for connected sums](connected-sum-split-homology.md).
$\blacksquare$
