---
name: Both summands of a fully T₄ sum are fully T₄
kind: transfer
operator: sum
clauses:
  - [~result.fully-t4, arg1.fully-t4]
  - [~result.fully-t4, arg2.fully-t4]
status: lean
lean: TopologyByExample.fullyT4Space_of_sum
lean_proof: "⟨fun _ ↦ (TopologyByExample.fullyT4Space_of_sum (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.fullyT4Space_of_sum (X := X) (Y := Y)).2⟩"
---
## Statement

If $X\sqcup Y$ is [fully T₄](../properties/fully-t4.md), then both $X$ and $Y$
are fully T₄.

## Proof

Each summand is a closed subspace. Apply
[inheritance by closed subspaces](closed-subspace-fully-t4.md). $\blacksquare$
