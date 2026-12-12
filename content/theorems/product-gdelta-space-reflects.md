---
name: Factors of nonempty $G_\delta$ products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
clauses:
- - ~result.gdelta-space
  - arg1.gdelta-space
- - ~result.gdelta-space
  - arg2.gdelta-space
lean: TopologyByExample.GDeltaSpace.factors
lean_proof: ⟨fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors
  (X := X)).2⟩
---
## Statement

If a nonempty product $X\times Y$ is a $G_\delta$ space, then both $X$ and $Y$ are $G_\delta$ spaces.

## Proof

Every closed set in a subspace is the trace of a closed set in the ambient space. Taking traces preserves countable intersections and relative openness, so the property passes to subspaces. Fixing one coordinate embeds the other factor in the product. $\blacksquare$
