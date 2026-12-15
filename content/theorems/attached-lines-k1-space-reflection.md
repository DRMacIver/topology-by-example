---
name: 'The base of a space with attached lines inherits the $k_1$ property'
kind: transfer
operator: attached-lines
clauses:
  - [~result.k1-space, arg1.k1-space]
status: lean
lean: TopologyByExample.AttachedLines.compactlyCoherent
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.compactlyCoherent"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [a $k_1$-space](../properties/k1-space.md), then so is $X$.

## Proof

Write $i$ and $r$ for the [zero section and projection](attached-lines-zero-section.md).
Suppose $A\subseteq X$ has open inverse image under every continuous map
from a compact space. Then $r^{-1}(A)$ has the same property by composition
with $r$, so it is open in $L(X)$. Thus $A=i^{-1}(r^{-1}(A))$ is open. $\blacksquare$
