---
name: Selections of closures on layered square sheets
kind: transfer
operator: layered-square-sheet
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
  (X := X) (Q := unitInterval × unitInterval) (b := true);
  let l := TopologyByExample.Sheet.almostLindelof_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  let q := TopologyByExample.Sheet.quasiHClosed_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  ⟨a.1, a.2, l.1, l.2, q.1, q.2⟩
---
## Statement

The [layered square sheet](../operators/layered-square-sheet.md) over
$X$ has each of the following properties exactly when $X$ does.

* [Almost hereditary Lindelöfness](../properties/almost-hereditarily-lindelof.md)
* [Almost Lindelöfness](../properties/almost-lindelof.md)
* [Quasi-H-closedness](../properties/quasi-h-closed.md)

## Proof

The first projection is a continuous surjection. For a family of open
sets on $X$, select among their inverse images. The closure of each
inverse image projects inside the closure of the corresponding set,
so each selection property passes from the sheet to $X$.

Conversely, the ordinary product with the square preserves
[almost hereditary Lindelöfness](product-almost-hereditarily-lindelof-countable-network.md)
since the square has a countable base. Compactness of the square gives
the corresponding product results for
[almost Lindelöfness](product-almost-lindelof-quasi-h-closed.md) and
[quasi-H-closedness](product-quasi-h-closed.md).

Given an open set $W$ of the sheet, let $V$ be the product interior
of its closure. Each basic piece $U\setminus E$ of $W$ is dense in
the product open set $U$, since $E$ belongs to the defining ideal.
The two topologies give $W$ the same closure. Thus $W\subseteq V$
and the product closure of $V$ equals the closure of $W$.
Replacing each member of the given family in this way gives a
family of product open sets covering at least the original union.
Any selection of their closures therefore works for the corresponding
original members. $\blacksquare$
