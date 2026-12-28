---
name: 'Completely Baire $\Delta$-spaces are quasi-sober'
kind: implication
hypotheses: [completely-baire, delta-set-space]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober_of_deltaSet
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[$\Delta$-space](../properties/delta-set-space.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

An irreducible closed set $F$ is
[finite](completely-baire-delta-set-space-finite-irreducible.md).
It is the union of the closures of its points.
By irreducibility one of those finitely many closures equals $F$.
$\blacksquare$
