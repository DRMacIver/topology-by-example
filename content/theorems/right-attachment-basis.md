---
name: Countability and separation in the right attachment
kind: transfer
operator: right-attachment
clauses:
  - [~arg1.countable, result.countable]
  - [~arg1.t0, result.t0]
  - [~arg1.first-countable, result.first-countable]
status: lean
lean: TopologyByExample.RightAttachment.countable
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.RightAttachment.countable,
  fun h ↦ by let := h; exact TopologyByExample.RightAttachment.t0,
  fun h ↦ by let := h; exact TopologyByExample.RightAttachment.firstCountable⟩
---
## Statement

The [right attachment](../operators/right-attachment.md) preserves
countability, the $T_0$ property and first countability.

## Proof

The product $P=\mathbb Q\times X$ inherits each of these properties
from $X$. Only countably many points are added. The open set $P$
distinguishes each of its points from every added point, and $p$ is
isolated. Of two distinct shadows, a basic neighbourhood of the one
with larger coordinate misses the other. Each shadow has a countable
neighbourhood basis indexed by the rational right endpoints.
$\blacksquare$
