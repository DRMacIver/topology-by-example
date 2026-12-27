---
name: The Lindelöf degree of a product with a P-space
kind: general
concerns: {properties: [lindelof, p-space]}
status: lean
lean: TopologyByExample.Cardinals.lindelofDegree_prod_le_of_pSpace
---
## Statement

If $X$ is [Lindelöf](../properties/lindelof.md) and $Y$ is a [P-space](../properties/p-space.md),
then $L(X\times Y)\leq L(Y)$.

## Proof

The [projection onto $Y$ is closed](p-space-lindelof-projection.md)
and each fibre is homeomorphic to $X$. Its degree is thus $\aleph_0$,
at most $L(Y)$. Apply the [closed map bound](lindelof-degree-closed-map.md). $\blacksquare$
