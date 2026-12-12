---
name: First countability of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.t1, ~arg1.first-countable, result.first-countable]
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.reflectFirstCountableTopology,
  fun _ _ ↦ TopologyByExample.AlexandroffDuplicate.firstCountableTopology⟩
status: lean
lean: TopologyByExample.AlexandroffDuplicate.reflectFirstCountableTopology
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
is [first countable](../properties/first-countable.md), then $X$ is first
countable. The converse holds for [T₁ spaces](../properties/t1.md).

## Proof

Restrict local bases to the inner copy for the first assertion.
Conversely, if $X$ is T₁ and first countable, take a countable open
local base at $x$. For each member $U$ take $B(U,\{x\})$ to obtain a
countable local base at $i(x)$. The outer points are isolated. $\blacksquare$
