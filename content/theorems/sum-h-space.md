---
name: A disjoint sum admits an H-space structure iff at least one summand does
kind: transfer
operator: sum
clauses:
  - [~result.h-space, arg1.h-space, arg2.h-space]
  - [~arg1.h-space, result.h-space]
  - [~arg2.h-space, result.h-space]
status: lean
lean: TopologyByExample.sum_admitsHSpaceStructure_iff
lean_proof: >-
  ⟨TopologyByExample.sum_admitsHSpaceStructure_iff.mp,
  fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inr h)⟩
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ admits an
[H-space structure](../properties/h-space.md) if and only if at least
one of $X$ and $Y$ does.

## Proof

Suppose first that $X$ has an H-space structure with unit $e$. Keep
its multiplication on $X\times X$. If exactly one input belongs to
$Y$, return that input. If both belong to $Y$, return the first.
The resulting multiplication is continuous since the four products
of summands are clopen. Multiplication by $e$ on either side fixes
every point of $Y$, so both unit homotopies extend by leaving $Y$
fixed. The same argument works with the summands interchanged.

Conversely, suppose the sum has an H-space structure. Interchanging
the summands if necessary, let its unit $e$ belong to $X$. The map
$r\colon X\sqcup Y\to X$ fixing $X$ and sending $Y$ to $e$ is continuous.
Restrict the multiplication to $X\times X$ and compose with $r$.
The product of $e$ with itself remains $e$. Restricting each unit
homotopy to $[0,1]\times X$ and composing with $r$ gives the required
homotopy on $X$ fixing $e$. $\blacksquare$
