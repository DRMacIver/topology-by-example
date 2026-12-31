---
name: 'Under PFA finite-dimensional $T_1$ spaces of countable spread have cardinality at most $\mathfrak c$'
kind: implication
hypotheses: [t1, finite-dimensional, countable-spread]
conclusion: cardinality-at-most-c
axioms: [pfa]
status: lean
lean: TopologyByExample.DeltaHeight.cardinal_pfa
lean_proof: "TopologyByExample.DeltaHeight.cardinal_pfa (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space of
[countable spread](../properties/countable-spread.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Every subspace has countable spread and hence is
[almost hereditarily Lindelöf under PFA](pfa-countable-spread-almost-hereditarily-lindelof.md).
Thus the [height bound](finite-dimensional-gdelta-height.md) applies.
As in the [hereditarily Lindelöf case](finite-dimensional-hereditarily-lindelof-cardinality.md),
successively deleting the relative $G_\delta$ points exhausts the
space in finitely many steps. Each deleted set has countable spread
and $G_\delta$ points, so has
[cardinality at most $\mathfrak c$](gdelta-points-countable-spread-implies-cardinality-at-most-c.md).
Their union satisfies the same bound. $\blacksquare$
