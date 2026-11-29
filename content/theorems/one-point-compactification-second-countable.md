---
name: If a one-point compactification is second countable, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.secondCountableTopology_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint"
---
## Statement

If $X^*$ is [second countable](../properties/second-countable.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, and
[subspaces of second countable spaces are second countable](subspace-second-countable.md).
$\blacksquare$
