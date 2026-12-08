---
name: A nonempty product embeds in the real line only if both factors do
kind: transfer
operator: product
clauses:
- - ~result.embeddable-in-real-line
  - arg1.embeddable-in-real-line
- - ~result.embeddable-in-real-line
  - arg2.embeddable-in-real-line
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [embeddable in the real line](../properties/embeddable-in-real-line.md), then both $X$ and $Y$ embed in the real line.

## Proof

Each factor embeds as a fibre inside $X \times Y$, so an embedding of $X \times Y$ into $\mathbb{R}$ restricts to each factor. $\blacksquare$
