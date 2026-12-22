---
name: No two-pole extension is rigid
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.rigid]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_rigidSpace
---
## Statement

No [two-pole extension](../operators/two-pole-extension.md) is
[rigid](../properties/rigid.md).

## Proof

The map that fixes every point of $X$ and swaps the two poles is a non-identity
self-homeomorphism of $S(X)$. $\blacksquare$
