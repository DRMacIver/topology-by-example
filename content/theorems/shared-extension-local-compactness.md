---
name: Compact neighbourhoods in a shared extension
kind: transfer
operator: shared-extension
clauses:
  - [~arg1.locally-compact, result.locally-compact]
  - [~result.weakly-locally-compact, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.SharedExtension.locallyCompact
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.SharedExtension.locallyCompact,
  fun h ↦ by let := h; exact TopologyByExample.SharedExtension.weak_of_extension⟩
---
## Statement

The [shared extension](../operators/shared-extension.md) preserves local
compactness. If the extension is weakly locally compact then so is $X$.

## Proof

For $x\in X$ take a basic neighbourhood $E(U)$ of $x$. If $X$ is
locally compact, take a compact neighbourhood $K$ of $x$ inside $U$.
Then $E(K)$ is a [compact](shared-extension-compact.md) neighbourhood
inside $E(U)$. The added points are isolated. For the other implication
intersect a compact neighbourhood with the closed copy of $X$.
$\blacksquare$
