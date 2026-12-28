---
name: Gδ diagonal in the Katětov extension of a discrete space
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, ~result.gdelta-diagonal, arg1.cardinality-at-most-c]
  - [~arg1.discrete, ~arg1.cardinality-at-most-c, result.gdelta-diagonal]
status: lean
lean: TopologyByExample.KatetovExtension.gdeltaDiagonal_discrete
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.KatetovExtension.gdeltaDiagonal_discrete _ _ h).mp,
   fun h ↦ (@TopologyByExample.KatetovExtension.gdeltaDiagonal_discrete _ _ h).mpr⟩
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of a
[discrete](../properties/discrete.md) space $D$ has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
if and only if [$|D|\le\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

If $|D|\le\mathfrak c$, then $D$ admits a
[separable metrizable compression](discrete-cardinality-at-most-c-implies-separable-compression.md).
Thus its extension [has a $G_\delta$ diagonal](katetov-extension-gdelta-diagonal.md).

Conversely the extension is [quasi-H-closed](katetov-extension-quasi-h-closed.md),
hence [almost Lindelöf](quasi-h-closed-implies-almost-lindelof.md)
and [weakly Lindelöf](almost-lindelof-implies-weakly-lindelof.md).
If it has a $G_\delta$ diagonal then it has
[at most $\mathfrak c$ isolated points](weakly-lindelof-gdelta-diagonal-isolated-bound.md).
These include the entire [open copy of $D$](katetov-extension-embedding.md).
$\blacksquare$
