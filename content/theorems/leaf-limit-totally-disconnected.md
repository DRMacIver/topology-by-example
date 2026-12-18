---
name: Total disconnectedness of a leaf limit extension
kind: transfer
operator: leaf-limit
clauses:
  - [~arg1.t1, ~arg1.totally-disconnected, result.totally-disconnected]
status: lean
lean: TopologyByExample.LeafLimit.open_leaf
lean_proof: 'fun h k ↦ by let := h; let := k; exact inferInstance'
---
## Statement

The [leaf limit extension](../operators/leaf-limit.md) of a totally
disconnected $T_1$ space is totally disconnected.

## Proof

The leaves are [clopen singletons](leaf-limit-basic.md), so any connected
set meeting one is a singleton. In the subspace left after removing the
leaves the tip and the original copy are complementary open sets.
A connected set avoiding the leaves therefore lies in the tip alone
or in $X$, where it has at most one point. $\blacksquare$
