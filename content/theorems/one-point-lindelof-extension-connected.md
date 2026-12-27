---
name: 'Connected one-point Lindelöf extensions of crowded P-spaces'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.p-space, ~arg1.t1, arg1.has-isolated-point, result.connected]
status: lean
lean: TopologyByExample.LindelofExtension.connected
lean_proof: >-
  fun _ _ ↦ or_iff_not_imp_left.mpr TopologyByExample.LindelofExtension.connected
---
## Statement

If $X$ is a [$T_1$](../properties/t1.md) [P-space](../properties/p-space.md)
without [isolated points](../properties/has-isolated-point.md), its
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [connected](../properties/connected.md).

## Proof

Every nonempty open subset of $X$ is uncountable. Otherwise deleting all
but one point of that set would leave an open singleton, since
[countable sets are closed](t1-p-space-implies-countable-sets-closed.md).

In a separation of $L(X)$ one side would contain the new point. Its
complement would be a nonempty countable open subset of $X$. $\blacksquare$
