---
name: Clopen sets, metric topologies and cozero sets on layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [~result.countably-many-clopen-sets, arg1.countably-many-clopen-sets]
  - [~arg1.countably-many-clopen-sets, result.countably-many-clopen-sets]
  - [~result.submetrizable, arg1.submetrizable]
  - [~arg1.submetrizable, result.submetrizable]
  - [~result.cozero-complemented, arg1.cozero-complemented]
status: lean
lean: TopologyByExample.Sheet.cozeroComplemented
lean_proof: >-
  let c := TopologyByExample.Sheet.countablyManyClopens_iff
  (X := X) (Q := unitInterval × unitInterval) (b := true);
  let s := TopologyByExample.Sheet.submetric_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  ⟨c.1, c.2, s.1, s.2, TopologyByExample.Sheet.cozeroComplemented⟩
---
## Statement

The [layered square sheet](../operators/layered-square-sheet.md)
over $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $X$ does, and is [submetrizable](../properties/submetrizable.md)
if and only if $X$ is. If the sheet is
[cozero complemented](../properties/cozero-complemented.md), then so is $X$.

## Proof

The sheet and the product have the same continuous maps to regular
spaces. This gives the same clopen sets, by maps to a discrete pair,
and the same coarser metrizable topologies, by the identity map into
each such topology. The square is connected, so the product has
[exactly the clopen sets pulled back from $X$](product-countable-clopens-connected-factor.md).
It is also metrizable, so [submetrizability of the product](product-submetrizable.md)
is equivalent to that of $X$.

The cozero sets agree too, by maps to the real line. A union of two
cozero sets is open and hence has the same closure in both topologies.
Thus cozero complements on the sheet are also cozero complements on
the product. Now [project to $X$](product-cozero-complemented-first-factor.md)
using separability of the square. $\blacksquare$
