---
name: Surjectivity of blow-down on positive homology
kind: general
concerns: {properties: [torsion-free-homology, acyclic]}
status: lean
lean: TopologyByExample.BlowUp.down_homology_surjective
---
## Statement

For the [blow-up](blow-up-side.md) at $c=b(0)$, the blow-down
$d:B\to M$ induces a surjection on $H_j(-;R)$ for every $j>0$
and every commutative ring $R$.

## Proof

Cover $M$ by $U$ and $V=M\setminus\{c\}$. The parametrisation
on the interior is a homeomorphism onto $U$, since the map
from the compact ball is closed onto its image and the interior
is the full preimage of $U$. Thus $U$ is contractible and
$U\cap V$ retracts onto a $(2n-1)$-sphere.

For $j\ne 2n$, the Mayer–Vietoris map on $H_{j-1}$ from the
intersection to the two pieces is injective. This group is zero
for $j>1$, and in degree zero its map into $H_0(U)$ is an
isomorphism. Hence every class in $H_j(M)$ comes from $V$,
where [blow-down is a homeomorphism](blow-up-down.md).

For $j=2n$, the preimage of $U$ identifies with
[punctured projective space](blow-up-side.md). It retracts
onto $\mathbb{CP}^{n-1}$ by shrinking the first coordinate
to zero, so its [homology in degree $2n-1$ vanishes](../families/complex-projective-spaces/results/homology.md).
The map over $U$ is therefore injective in that degree and
surjective in degree $2n$. Over $V$ and over the intersection
it is a homeomorphism. Apply
[Mayer–Vietoris comparison](mayer-vietoris-surjective.md).
$\blacksquare$
