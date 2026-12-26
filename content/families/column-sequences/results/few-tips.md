---
name: 'Subspaces with finitely many tips'
order: 14
status: lean
lean: TopologyByExample.ColumnSequences.Data.metrizable_of_finite_tips
---
## Statement

Every subspace meeting $Y$ in a finite set is metrizable.

## Proof

Restrict the cover by the [closed discrete pieces](discrete-cover.md)
to the subspace. Each level expands by isolated singletons, still
locally finite in the subspace. Each singleton piece and the finite
set of remaining tips have locally finite expansions using the whole
subspace. First countability and regular Hausdorffness pass to the
subspace. Apply the [metrization theorem](../../../theorems/metrizable-locally-finite-expansions.md). $\blacksquare$
