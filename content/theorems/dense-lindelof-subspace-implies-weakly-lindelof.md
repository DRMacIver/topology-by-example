---
name: A space with a dense Lindelöf subspace is weakly Lindelöf
kind: general
concerns:
  properties: [lindelof, weakly-lindelof]
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.of_dense
---
## Statement

A space with a dense [Lindelöf](../properties/lindelof.md) subspace
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Restrict an open cover to the dense subspace. A countable subcover there
comes from a countable subfamily of the original cover whose union contains
the dense subspace. $\blacksquare$
