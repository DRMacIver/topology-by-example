---
name: One-point compactifications reflect punctiformity and real-line embeddability
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.punctiform, arg1.punctiform]
  - [~result.embeddable-in-real-line, arg1.embeddable-in-real-line]
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_punctiform_of_onePoint
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_punctiform_of_onePoint, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_onePoint⟩"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is [punctiform](../properties/punctiform.md) or [embeddable in the real line](../properties/embeddable-in-real-line.md), then $X$ inherits the same property.

## Proof

Both properties are hereditary, and $X$ embeds as an open subspace of $X^*$. $\blacksquare$
