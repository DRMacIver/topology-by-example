---
name: 'Under PFA finite-dimensional $T_1$ spaces of countable spread with open orbits have $G_\delta$ points'
kind: implication
hypotheses: [finite-dimensional, t1, countable-spread, open-orbits]
conclusion: gdelta-points
axioms: [pfa]
status: lean
lean: TopologyByExample.DeltaHeight.of_pfa
lean_proof: "TopologyByExample.DeltaHeight.of_pfa (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space of
[countable spread](../properties/countable-spread.md) with
[open homeomorphism orbits](../properties/open-orbits.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Every subspace has countable spread and is therefore
[almost hereditarily Lindelöf](pfa-countable-spread-almost-hereditarily-lindelof.md)
under PFA. By the [height bound](finite-dimensional-gdelta-height.md)
each orbit has a relative $G_\delta$ point. The orbit is open, so the
point is $G_\delta$ in the whole space. All other points of the orbit
are its images under homeomorphisms. $\blacksquare$
