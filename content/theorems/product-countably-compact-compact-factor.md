---
name: The product of a countably compact space and a compact space is countably compact
kind: transfer
status: lean
lean: TopologyByExample.countablyCompactSpace_prod_of_compact_right
operator: product
clauses:
  - [~arg1.countably-compact, ~arg2.compact, result.countably-compact]
  - [~arg1.compact, ~arg2.countably-compact, result.countably-compact]
lean_proof: ⟨fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_right,
  fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_left⟩
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md) and $K$ is
compact, then $X \times K$ and $K \times X$ are countably compact.

## Proof

Because $K$ is compact, the projection $X \times K \to X$ is closed (by the
tube lemma); it is also continuous and has compact fibres $\{x\} \times K$, so
it is proper. The inverse image of the countably compact space $X$ is the whole
product $X \times K$, which is therefore countably compact by
[preservation under proper inverse images](proper-countably-compact-preimage.md).
The coordinate interchange $(x, k) \mapsto (k, x)$ is a homeomorphism, giving
the same for $K \times X$. $\blacksquare$
