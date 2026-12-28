---
name: Clopen sets, metric topologies and cozero sets on layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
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
  (X := X) (Q := ℕ → Bool) (b := true);
  let s := TopologyByExample.Sheet.submetric_iff
  (X := X) (P := ℕ → Bool) (b := true);
  ⟨c.1, c.2, s.1, s.2, TopologyByExample.Sheet.cozeroComplemented⟩
---
## Statement

The [layered Cantor sheet](../operators/layered-cantor-sheet.md)
over $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $X$ does, and is [submetrizable](../properties/submetrizable.md)
if and only if $X$ is. If the sheet is
[cozero complemented](../properties/cozero-complemented.md), then so is $X$.

## Proof

As for the [layered square sheet](layered-square-sheet-regular-targets.md),
continuous maps to regular spaces are the same on the sheet and the
ordinary product, and the closures of cozero sets agree. Consequently
the clopen sets, coarser metrizable topologies and cozero complements
are unchanged.

Cantor space has countably many clopen sets since each is a finite
union of basic cylinders by compactness. Thus countability of the
clopen sets passes from $X$ to the product by the
[compact factor theorem](product-countable-clopens-compact-factor.md),
and in the reverse direction by projection.
Cantor space is also separable metrizable, so the product results for
[submetrizability](product-submetrizable.md) and
[cozero complementation](product-cozero-complemented-first-factor.md)
give the remaining claims. $\blacksquare$
