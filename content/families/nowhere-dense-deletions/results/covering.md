---
name: 'Extent, spread and Lindelöf degrees'
order: 19
status: lean
lean: TopologyByExample.ThinDeletion.covering
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$, the extent, spread, Lindelöf
degree and hereditary Lindelöf degree of $X_\kappa$ are
all $\min(\lambda,\mathfrak c)$.

## Proof

*Lower bounds.* Choose $\min(\lambda,\mathfrak c)$ points
of a [nowhere dense Cantor copy](cantor.md). They form a
[closed discrete set](closed-discrete.md). This witnesses
the lower bounds for extent and spread. The open complements
of all but one of its points form a cover requiring that
many members, giving both Lindelöf lower bounds.

*Upper bounds.* For an open cover of any subspace $S$ of
the refinement write each member as $S\cap(U_i\setminus N_i)$
using the [open difference formula](open-difference.md).
Countably many $U_i$ cover $S$ by second countability in
the original topology. The corresponding refined sets miss
at most $\lambda$ points of $S$, so adding at most $\lambda$
more members gives a subcover. There is also the
[cardinality bound](../values/cardinality-c.md) $\mathfrak c$.
Apply the result to discrete subspaces covered by their
singletons for the extent and spread bounds. $\blacksquare$
