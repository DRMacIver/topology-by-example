---
name: The full homology splitting of a blow-up
kind: general
concerns: {properties: [torsion-free-homology, trivial-first-homology, rationally-acyclic]}
status: lean
lean: TopologyByExample.BlowUp.positive_homology
---
## Statement

For the [blow-up](blow-up-side.md) of $M$ in complex dimension
$n$ and any commutative coefficient ring $R$, there is an isomorphism
$$
H_j(B;R)\cong H_j(M;R)\oplus H_j(\mathbb{CP}^{n-1};R)
\qquad(j>0).
$$

## Proof

For $j>2n-2$ the [second summand vanishes](../families/complex-projective-spaces/results/homology.md)
and [blow-down is an isomorphism](blow-up-homology-isomorphism.md).
In lower positive degrees use the [open cover](blow-up-homology-surjection.md)
of $M$ and its preimage. The intersection has the homotopy type of
$S^{2n-1}$ in each cover. Thus $H_j$ of the intersection vanishes,
and its $H_{j-1}$ maps injectively into the direct sum for the two
pieces, including when $j=1$ by connectedness. Mayer–Vietoris
identifies $H_j$ of each union with the direct sum of $H_j$ of
its pieces. The punctured complement is unchanged, while $U$
is contractible and its preimage retracts to the exceptional
$\mathbb{CP}^{n-1}$. $\blacksquare$
