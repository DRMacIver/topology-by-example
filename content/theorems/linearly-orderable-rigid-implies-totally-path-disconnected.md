---
name: Rigid linearly orderable spaces are totally path disconnected
kind: implication
hypotheses: [linearly-orderable, rigid]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace"
---
## Statement

Every [rigid](../properties/rigid.md) [linearly orderable](../properties/linearly-orderable.md) space is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $X$ carry the order topology of a linear order. A nonconstant path in $X$ contains an arc, which is the image of $[0, 1]$ under a strictly monotone continuous map $g$, and so is an order interval $[a, b]$ with $a < b$. The map sending $g(t)$ to $g(t^2)$ on $[a, b]$ and fixing every other point is a strictly increasing bijection of $X$ onto itself, hence a homeomorphism, and it is not the identity. $\blacksquare$
