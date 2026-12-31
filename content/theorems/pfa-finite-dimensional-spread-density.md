---
name: 'Under PFA finite-dimensional $R_0$ spaces of countable spread have density at most $\mathfrak c$'
kind: implication
hypotheses: [r0, finite-dimensional, countable-spread]
conclusion: density-at-most-c
axioms: [pfa]
status: lean
lean: TopologyByExample.DeltaHeight.density_pfa
lean_proof: "TopologyByExample.DeltaHeight.density_pfa (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[countable spread](../properties/countable-spread.md) has
[density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Choose one representative of each class of topologically indistinguishable
points, forming a subspace $Y$. This subspace is dense since every open
set contains the whole class of each of its points. It is
[$T_1$](../properties/t1.md) by the $R_0$ condition, and inherits
countable spread.

The map sending each point to its representative is continuous,
since open sets are unions of classes. Pulling back a finite open
cover of $Y$ by this map, shrinking the cover with the given dimension
bound and restricting to $Y$ shows that $Y$ is finite-dimensional.
Now apply the [cardinal bound](pfa-finite-dimensional-spread-cardinality.md)
to $Y$. $\blacksquare$
