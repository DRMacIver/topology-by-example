---
name: Strict Fréchet selection in duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~arg1.t1, ~result.strictly-frechet-urysohn, arg1.strictly-frechet-urysohn]
  - [~arg1.t1, ~arg1.strictly-frechet-urysohn, result.strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.UncountableDuplicate.strict_iff
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.UncountableDuplicate.strict_iff.mp,
  fun _ ↦ TopologyByExample.UncountableDuplicate.strict_iff.mpr⟩
---
## Statement

For a [T₁](../properties/t1.md) space $X$, the
[duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The property restricts to $i(X)$. In the other direction, take any
sequence $A_n$ whose closures contain a common point. At a leaf the
constant sequence suffices. At an original point $i(x)$, use the
[projection and lifting argument for strong selection](uncountable-duplicate-strongly-frechet-urysohn.md).
Each modified projection $P_x(A_n)$ has $x$ in its closure. Strict
selection in $X$ gives $v_n\in P_x(A_n)$ tending to $x$, without
requiring the sets to decrease. The same successive choice of lifts,
using distinct leaves when needed over $x$, gives $u_n\in A_n$ tending
to $i(x)$. $\blacksquare$
