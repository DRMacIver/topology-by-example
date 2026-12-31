---
name: Separability of a private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.countable, result.separable]
  - [~result.separable, arg1.countable]
status: lean
lean: TopologyByExample.FiniteLeafExtension.separable_iff
lean_proof: "⟨TopologyByExample.FiniteLeafExtension.separable_iff.mpr, TopologyByExample.FiniteLeafExtension.separable_iff.mp⟩"
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of a space $X$ is [separable](../properties/separable.md) if and only if $X$ is [countable](../properties/countable.md).

## Proof

If $X$ is countable, the extension has only countably many points and is therefore separable. Conversely, each $x \in X$ admits the isolated leaf $(x, 0)$ as a nonempty clopen singleton, so any dense subset of the extension must contain $(x, 0)$ for every $x \in X$. A countable dense subset therefore maps injectively from $X$, forcing $X$ to be countable. $\blacksquare$
