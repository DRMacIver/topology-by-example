---
name: If a one-point compactification is first countable, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.first-countable, arg1.first-countable]
status: lean
lean: TopologyByExample.firstCountableTopology_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.firstCountableTopology_of_onePoint"
---
## Statement

If $X^*$ is [first countable](../properties/first-countable.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, and
[subspaces of first countable spaces are first countable](subspace-first-countable.md).
$\blacksquare$
