---
name: Cantor sets in private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.contains-cantor-set, arg1.contains-cantor-set, arg2.contains-cantor-set]
  - [~arg1.contains-cantor-set, result.contains-cantor-set]
  - [~arg2.contains-cantor-set, result.contains-cantor-set]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.PrivateCocountableExtension.containsCantor_iff.mp h,
  fun h ↦ TopologyByExample.PrivateCocountableExtension.containsCantor_iff.mpr (Or.inl h),
  fun h ↦ TopologyByExample.PrivateCocountableExtension.containsCantor_iff.mpr (Or.inr h)⟩
status: lean
lean: TopologyByExample.PrivateCocountableExtension.containsCantor_iff
---
## Statement

Let $X$ be nonempty. The
[private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ or $N$ does.

## Proof

A Cantor set missing all the added copies lies in $X$. If it meets
one of the copies, that copy is open, so the
[open trace theorem](cantor-open-trace.md) supplies a Cantor set in $N$.
Conversely both spaces embed in the extension, since any point of $X$
has a copy of $N$ belonging to it. $\blacksquare$
