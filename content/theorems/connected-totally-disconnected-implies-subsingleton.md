---
name: Connected, totally disconnected spaces have at most one point
kind: implication
hypotheses: [connected, totally-disconnected]
conclusion: subsingleton
status: lean
lean: subsingleton_of_preconnected_totallyDisconnected
---
## Statement

Every [connected](../properties/connected.md),
[totally disconnected](../properties/totally-disconnected.md) space
[has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be connected and totally disconnected. Then $X$ itself is a connected
subset of $X$, and every connected subset of $X$ has at most one point.
$\blacksquare$
