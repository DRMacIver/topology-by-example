---
name: The one-point compactification of a space that is not normal is not completely normal
kind: transfer
operator: one-point-compactification
clauses:
  - [arg1.normal, ~result.completely-normal]
status: lean
lean: TopologyByExample.not_completelyNormalSpace_onePoint
lean_proof: "fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h"
---
## Statement

If $X$ is not [normal](../properties/normal.md), then $X^*$ is not
[completely normal](../properties/completely-normal.md).

## Proof

The space $X$ is a subspace of $X^*$, so this is the theorem that
[a space with a subspace that is not normal is not completely normal](non-normal-subspace-not-completely-normal.md).
$\blacksquare$
