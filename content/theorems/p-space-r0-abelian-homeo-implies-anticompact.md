---
name: R₀ P-spaces with an abelian homeomorphism group are anticompact
kind: implication
hypotheses: [p-space, r0, abelian-homeomorphism-group]
conclusion: anticompact
status: lean
lean: TopologyByExample.HomeoGroups.anticompact_of_pSpace_r0_abelianHomeo
---
## Statement

Every [R₀](../properties/r0.md) [P-space](../properties/p-space.md)
with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [anticompact](../properties/anticompact.md).

## Proof

A permutation of a class of topologically indistinguishable points
extends by the identity to a homeomorphism. Thus the full permutation
group of each class embeds in the homeomorphism group. Since this
subgroup is abelian, each class is
[finite](discrete-abelian-homeo-implies-finite.md).

Suppose a compact set contains a countably infinite subset $D$. At each
point $x$, for every $d\in D$ distinguishable from $x$, choose an open
neighbourhood of $x$ missing $d$. This is possible by the R₀ axiom.
Intersect the chosen neighbourhoods to obtain an open neighbourhood
meeting $D$ in only finitely many points. A finite subcover of the
compact set would then make $D$ finite. $\blacksquare$
