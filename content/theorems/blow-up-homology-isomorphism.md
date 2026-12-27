---
name: Isomorphism of odd and high homology under blow-down
kind: general
concerns: {properties: [trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.BlowUp.down_homology_bijective
---
## Statement

For the [blow-up](blow-up-side.md) in complex dimension $n$,
the blow-down induces an isomorphism on $H_j(-;R)$ for $j>0$
odd or $j>2n-2$, with any commutative coefficient ring $R$.

## Proof

Use the [two open sets and their preimages](blow-up-homology-surjection.md).
The preimage of $U$ retracts to $\mathbb{CP}^{n-1}$, whose
[homology](../families/complex-projective-spaces/results/homology.md)
vanishes in the stated degrees. Thus blow-down is injective on
$H_j$ over $U$. It is a homeomorphism over the other open set
and the intersection. Now [injectivity](mayer-vietoris-injective.md)
and [surjectivity](blow-up-homology-surjection.md) give the result.
$\blacksquare$
