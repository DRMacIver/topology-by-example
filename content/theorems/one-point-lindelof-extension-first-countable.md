---
name: "First countability in the one-point Lindelöf extension"
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.countable, ~arg1.first-countable, result.first-countable]
status: lean
lean: TopologyByExample.LindelofExtension.reflectFirstCountable
lean_proof: "⟨fun _ ↦ TopologyByExample.LindelofExtension.reflectFirstCountable, fun _ _ ↦ TopologyByExample.LindelofExtension.firstCountable⟩"
---
## Statement

[First countability](../properties/first-countable.md) passes from the
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
of $X$ to $X$. The converse holds when $X$ is [countable](../properties/countable.md).

## Proof

The original space is open, so its points have the same local bases
in both spaces. If $X$ is countable the added point is isolated. $\blacksquare$
