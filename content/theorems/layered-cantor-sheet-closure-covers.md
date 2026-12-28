---
name: Selections of closures on layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~result.almost-hereditarily-lindelof, arg1.almost-hereditarily-lindelof]
  - [~arg1.almost-hereditarily-lindelof, result.almost-hereditarily-lindelof]
  - [~result.almost-lindelof, arg1.almost-lindelof]
  - [~arg1.almost-lindelof, result.almost-lindelof]
  - [~result.quasi-h-closed, arg1.quasi-h-closed]
  - [~arg1.quasi-h-closed, result.quasi-h-closed]
status: lean
lean: TopologyByExample.Sheet.almostHereditarilyLindelof_iff
lean_proof: >-
  let a := TopologyByExample.Sheet.almostHereditarilyLindelof_iff
  (X := X) (Q := ℕ → Bool) (b := true);
  let l := TopologyByExample.Sheet.almostLindelof_iff
  (X := X) (P := ℕ → Bool) (b := true);
  let q := TopologyByExample.Sheet.quasiHClosed_iff
  (X := X) (P := ℕ → Bool) (b := true);
  ⟨a.1, a.2, l.1, l.2, q.1, q.2⟩
---
## Statement

The [layered Cantor sheet](../operators/layered-cantor-sheet.md) over
$X$ has each of the following properties exactly when $X$ does.

* [Almost hereditary Lindelöfness](../properties/almost-hereditarily-lindelof.md)
* [Almost Lindelöfness](../properties/almost-lindelof.md)
* [Quasi-H-closedness](../properties/quasi-h-closed.md)

## Proof

The argument for the [layered square sheet](layered-square-sheet-closure-covers.md)
applies. Cantor space is also compact and second countable, so all
three properties pass to the product. The ideal contains no nonempty
product open set, and a sheet open set has the same closure in both
topologies. Hence each sheet open set is contained in the product
interior of its closure, allowing the selection to be made in the
ordinary product. In the reverse direction, use the continuous
projection onto $X$. $\blacksquare$
