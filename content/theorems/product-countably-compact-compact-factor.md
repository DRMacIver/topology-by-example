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

If $X$ is countably compact and $K$ is compact, then $X\times K$ and
$K\times X$ are countably compact.

## Proof

The projection $X\times K\to X$ is continuous, closed and has compact fibres,
so it is proper. The inverse image of the countably compact set $X$ is the whole
product, which is countably compact by
[preservation under proper inverse images](proper-countably-compact-preimage.md).
The coordinate interchange $(x,k)\mapsto(k,x)$ is a homeomorphism, giving the
other order of factors. $\blacksquare$
