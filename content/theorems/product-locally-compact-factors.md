---
name: Products of nonempty spaces reflect local compactness
kind: transfer
operator: product
clauses:
  - [~result.locally-compact, arg1.locally-compact]
  - [~result.locally-compact, arg2.locally-compact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.locallyCompactSpace_prod_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).2⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [locally compact](../properties/locally-compact.md), then both $X$ and $Y$ are locally compact.

## Proof

Because the coordinate projections are open and continuous surjections, images of compact neighbourhood bases in $X \times Y$ form compact neighbourhood bases in each nonempty factor. $\blacksquare$
