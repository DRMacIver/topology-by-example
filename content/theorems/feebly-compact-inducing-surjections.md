---
name: Feeble compactness and inducing surjections
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are exactly the
inverse images of the open sets of $Y$. Then $X$ is [feebly compact](../properties/feebly-compact.md)
if and only if $Y$ is feebly compact.

## Proof

*From $X$ to $Y$.* Apply the [dense image theorem](feebly-compact-dense-images.md) to $f$.

*From $Y$ to $X$.* Choose a right inverse $g$ of $f$.
It is continuous since $g^{-1}(f^{-1}(U))=U$ for each open $U\subseteq Y$.
Its image meets each nonempty open set $f^{-1}(U)$, so apply the
[dense image theorem](feebly-compact-dense-images.md) to $g$. $\blacksquare$
