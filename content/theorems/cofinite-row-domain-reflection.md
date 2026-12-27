---
name: Separation and compact saturated sets in cofinite row extensions
kind: transfer
operator: cofinite-row
clauses:
  - [~result.r0, arg1.r0]
  - [~result.coherent, arg1.coherent]
  - [~result.well-filtered, arg1.well-filtered]
status: lean
lean: TopologyByExample.CofiniteRow.coherent_of_extension
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.CofiniteRow.r0_of_extension,
   fun _ ↦ TopologyByExample.CofiniteRow.coherent_of_extension,
   fun _ ↦ TopologyByExample.CofiniteRow.wellFiltered_of_extension⟩
---
## Statement

If the [cofinite row extension](../operators/cofinite-row.md) of $X$ is
[R₀](../properties/r0.md), [coherent](../properties/coherent.md)
or [well-filtered](../properties/well-filtered.md), then $X$ has the corresponding property.

## Proof

*Separation.* The original space is a subspace, so it inherits the R₀ axiom.

*Compact saturated sets.* A compact saturated subset $K$ of $X$ remains compact in the extension.
It also remains saturated. Any original point outside $K$ can be excluded from an open
superset by taking such a set in $X$ and adjoining the entire row.
Any added point can be excluded by its open complement.
Thus coherence in the extension makes the intersection of two such sets compact, hence compact in $X$.

*Filtered families.* Let a nonempty filtered family of compact saturated subsets of $X$
have intersection inside an open set $U\subseteq X$. In the extension use the same family
and the open set formed by adjoining the entire row to $U$.
Well-filteredness yields a member contained in this open set.
Since this member lies in $X$, it is contained in $U$. $\blacksquare$
