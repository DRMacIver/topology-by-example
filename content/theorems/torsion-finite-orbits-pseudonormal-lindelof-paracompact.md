---
name: Paracompactness of pseudonormal Lindelöf spaces under periodic homeomorphisms
kind: implication
hypotheses: [pseudonormal, lindelof, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: paracompact
status: lean
lean: TopologyByExample.MinimalSeparation.paracompact_of_orbits
lean_proof: "@TopologyByExample.MinimalSeparation.paracompact_of_orbits X t h1 h2 h3 h4"
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
$y$ whose closure consists of points indistinguishable from $y$. This
class is finite, since an infinite class would admit a permutation of
infinite order. Extending it by the identity would give a homeomorphism
of infinite order. The [countable class criterion](countable-minimal-specialisations-paracompact.md)
therefore gives paracompactness. $\blacksquare$
