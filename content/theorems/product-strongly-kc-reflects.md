---
name: Strong KC passes from a nonempty product to both factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.strongly-kc, arg1.strongly-kc]
  - [~result.strongly-kc, arg2.strongly-kc]
status: lean
lean: TopologyByExample.stronglyKC_factors
lean_proof: "⟨fun h ↦ let _ := h; (TopologyByExample.stronglyKC_factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.stronglyKC_factors (X := X)).2⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is
[strongly KC](../properties/strongly-kc.md), then both $X$ and $Y$ are strongly KC.

## Proof

A countably compact subset of a subspace is countably compact in the
ambient space, so if the ambient space is strongly KC the subset is
closed there and hence in the subspace. Each factor embeds as a slice
of the product, by fixing a point in the other factor. $\blacksquare$
