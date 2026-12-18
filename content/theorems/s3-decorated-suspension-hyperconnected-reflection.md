---
name: "$S_3$-decorated suspensions reflect hyperconnectedness"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
status: lean
lean: TopologyByExample.OrdinalSumLeft.preirreducibleSpace_of
lean_proof: "fun h ↦ @TopologyByExample.OrdinalSumLeft.preirreducibleSpace_of _ _ _ _ h"
---
## Statement

If [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [hyperconnected](../properties/hyperconnected.md), then $X$ is
hyperconnected.

## Proof

Because $X$ is an open subspace of $S_{S_3}(X)$, any two nonempty open sets of $X$ are
nonempty open sets of $S_{S_3}(X)$ and therefore intersect. $\blacksquare$
