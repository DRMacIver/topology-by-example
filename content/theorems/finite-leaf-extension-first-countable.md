---
name: First countability of a private sequence extension over a countable T₁ space
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.t1, ~arg1.countable, ~result.first-countable, arg1.first-countable]
  - [~arg1.t1, ~arg1.countable, ~arg1.first-countable, result.first-countable]
status: lean
lean: TopologyByExample.FiniteLeafExtension.firstCountable_iff
lean_proof: >-
  ⟨fun ht hc ↦ by let := ht; let := hc; exact TopologyByExample.FiniteLeafExtension.firstCountable_iff.mp,
  fun ht hc ↦ by let := ht; let := hc; exact TopologyByExample.FiniteLeafExtension.firstCountable_iff.mpr⟩
---
## Statement

For countable $T_1$ spaces $X$, the
[private sequence extension](../operators/finite-leaf-extension.md)
is first countable if and only if $X$ is first countable.

## Proof

Given a countable open neighbourhood basis at $x$ in $X$, take the
sets $B(U,F)$ for its members $U$ and all finite sets $F$ of added
points. There are only countably many choices of $F$, and these sets
form a neighbourhood basis at $x$ in the extension. Every added point is
isolated. Conversely, first countability passes to subspaces. $\blacksquare$
