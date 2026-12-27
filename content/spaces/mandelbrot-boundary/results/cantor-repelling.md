---
name: 'Cantor sets of parameters with repelling cycles'
status: lean
lean: TopologyByExample.MandelbrotBoundary.exists_cantor_repelling
order: 40
---
## Statement

Every open set meeting $B$ contains a Cantor set of transcendental
boundary parameters $c$ for which every cycle repels, $K_c=J_c$,
and the critical orbit has no repetitions and has omega limit $K_c$.

## Proof

Intersect the residual sets for [repulsion](repelling.md),
[empty interior](empty-interior.md), [no repetitions](recurrence.md)
and [the omega limit](omega-limit.md). Remove the algebraic numbers.
These are countable and singletons have empty interior in $B$ by
[perfection](perfect.md). The resulting set is residual in the
compact metric space $B$. Apply the [Cantor subset theorem](../../../theorems/cantor-in-residual-sets.md)
in the relative topology. $\blacksquare$
