---
name: Paracompactness in pseudonormal Lindelöf $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, pseudonormal, lindelof]
conclusion: paracompact
status: lean
lean: TopologyByExample.LocallyClosedOrbits.paracompact
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) [$T_D$](../properties/t-d.md)
[$d$-space](../properties/d-space.md) with
[finitely many orbits](../properties/finitely-many-orbits.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each point has a [closed specialisation](locally-closed-orbit-closed-point.md).
Its singleton is a countable minimal specialisation class, so the
[countable class criterion](countable-minimal-specialisations-paracompact.md)
gives paracompactness. $\blacksquare$
