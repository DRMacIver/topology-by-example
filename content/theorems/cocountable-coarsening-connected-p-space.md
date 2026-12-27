---
name: 'Connected cocountable coarsenings of crowded P-spaces'
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.p-space, ~arg1.t1, arg1.has-isolated-point, result.connected]
status: lean
lean: TopologyByExample.CocountableAt.connected_of_pSpace
lean_proof: >-
  fun _ _ ↦ or_iff_not_imp_left.mpr
    (TopologyByExample.CocountableAt.connected_of_pSpace (p := Classical.choice))
---
## Statement

If $X$ is a [$T_1$](../properties/t1.md) [P-space](../properties/p-space.md)
without [isolated points](../properties/has-isolated-point.md), its
[cocountable coarsening](../operators/cocountable-coarsening.md)
is [connected](../properties/connected.md).

## Proof

In any separation of the coarsening the part missing the chosen
point would be countable. This part is a nonempty open set of $X$.
Deleting all but one of its points would leave an open singleton,
since [countable sets are closed](t1-p-space-implies-countable-sets-closed.md).
This contradicts the hypothesis. $\blacksquare$
