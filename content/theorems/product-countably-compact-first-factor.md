---
name: If a product is countably compact and its second factor is nonempty, its first factor is countably compact
kind: transfer
operator: product
clauses:
  - [~result.countably-compact, arg1.countably-compact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.countablyCompactSpace_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [countably compact](../properties/countably-compact.md) and $Y$ is nonempty, then $X$ is countably compact.

## Proof

Because $Y$ is nonempty, the projection $\pi_1 : X \times Y \to X$ is a continuous surjection. As a [continuous image of a countably compact space](continuous-image-countably-compact.md), $X$ is countably compact. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so countably compact, whatever $X$ is.
