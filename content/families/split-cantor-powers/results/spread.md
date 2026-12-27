---
name: 'Spread, hereditary density and hereditary Lindelöf degree'
when: [two]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.invariants
order: 17
---
## Statement

If $|I|\geq 2$, then the spread, hereditary density and hereditary
Lindelöf degree of $X^I$ all equal $\max(|I|,|Y|)$. These are
respectively the suprema of the sizes of discrete subspaces, the
densities of subspaces and the Lindelöf degrees of subspaces.
The Lindelöf degree bounds the size of a subcover needed for any
open cover.

## Proof

The [split pairs](pairs.md) give a discrete set of size $|Y|$.
Fixing one split base and putting its right copy in one variable
coordinate and its left copy elsewhere gives a discrete set of
size $|I|$, as in the [weight calculation](weight.md).
A discrete subspace requires all its points for density and its
singleton cover requires every member. This gives all three lower
bounds.

Restrict a base to an arbitrary subspace. Choose one point of
each nonempty basic open set for density. For an open cover
choose one covering member containing each basic open set which
is contained in a member. These choices give a subcover. Thus
weight bounds all three invariants from above. $\blacksquare$
