---
name: The hereditary Lindelöf property and one-point compactifications
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
status: lean
lean: TopologyByExample.OnePointTransfers.lindelof_transfer
---
## Statement

If $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), then the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is hereditarily Lindelöf.

## Proof

Any subspace of the extension consists of a subspace of $X$ and at most one further point. Restrict an open cover to the former, choose a countable subcover there, and add one member covering the extra point if necessary. $\blacksquare$
