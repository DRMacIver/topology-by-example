---
name: If a product is countably compact and its first factor is nonempty, its second factor is countably compact
kind: transfer
operator: product
clauses:
  - [~result.countably-compact, arg2.countably-compact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.countablyCompactSpace_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [countably compact](../properties/countably-compact.md) and $X$ is nonempty, then $Y$ is countably compact.

## Proof

Because $X$ is nonempty, the projection $\pi_2 : X \times Y \to Y$ is a continuous surjection. As a [continuous image of a countably compact space](continuous-image-countably-compact.md), $Y$ is countably compact. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so countably compact, whatever $Y$ is.
