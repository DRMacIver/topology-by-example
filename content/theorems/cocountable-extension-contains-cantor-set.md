---
name: Cantor sets in co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.contains-cantor-set, arg1.contains-cantor-set, arg2.contains-cantor-set]
  - [~arg1.contains-cantor-set, result.contains-cantor-set]
  - [~arg2.contains-cantor-set, result.contains-cantor-set]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.CocountableExtension.containsCantor_iff.mp h,
  fun h ↦ TopologyByExample.CocountableExtension.containsCantor_iff.mpr (Or.inl h),
  fun h ↦ TopologyByExample.CocountableExtension.containsCantor_iff.mpr (Or.inr h)⟩
status: lean
lean: TopologyByExample.CocountableExtension.containsCantor_iff
---
## Statement

The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ or $N$ does.

## Proof

A Cantor set in the extension either lies in $X$ or meets an open copy
of $N$. In the second case the [open trace theorem](cantor-open-trace.md)
gives a Cantor set in $N$. Conversely both spaces embed in the extension,
since there are free copies of $N$ even when $X$ is empty. $\blacksquare$
