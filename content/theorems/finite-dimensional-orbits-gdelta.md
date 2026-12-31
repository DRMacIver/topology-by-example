---
name: 'Finite-dimensional hereditarily Lindelöf $T_1$ spaces with open orbits have $G_\delta$ points'
kind: implication
hypotheses: [finite-dimensional, t1, hereditarily-lindelof, open-orbits]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.DeltaHeight.of_hereditarilyLindelof
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$T_1$](../properties/t1.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Every subspace is hereditarily Lindelöf, hence
[almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).
The [height bound](finite-dimensional-gdelta-height.md) gives a relative
$G_\delta$ point in each orbit. Since the orbit is open, this point is
$G_\delta$ in the whole space. Homeomorphisms carry it to every point
of the orbit. $\blacksquare$
