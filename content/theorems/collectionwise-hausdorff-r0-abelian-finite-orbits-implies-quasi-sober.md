---
name: Collectionwise Hausdorff R₀ spaces with abelian homeomorphism group and finitely many orbits are quasi-sober
kind: implication
hypotheses: [collectionwise-hausdorff, r0, abelian-homeomorphism-group, finitely-many-orbits]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.quasiSober_of_r0_abelian_finiteOrbits
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$R_0$](../properties/r0.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Every nonclosed point has a distinct topologically indistinguishable
partner by $R_0$. Their transposition is a homeomorphism.
Every homeomorphism commutes with it, hence preserves its two-point
support. The pair is therefore a whole orbit. There are only finitely
many such points.

A nonempty irreducible closed set $F$ contains at most one closed point, since
two distinct closed points form a closed discrete set and so have
disjoint open neighbourhoods. Thus $F$ is finite. It is the union of
the closures of its points, so irreducibility makes it one of these
closures. $\blacksquare$
