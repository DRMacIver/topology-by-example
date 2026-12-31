---
name: A private sequence extension is separable iff the original space is countable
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

If $X$ is countable, the extension has only countably many points and is therefore separable. Conversely, each $x \in X$ has the isolated added point $d(x, 0)$, which every dense subset of the extension must contain. These points are distinct for distinct $x$, so a countable dense subset forces $X$ to be countable. $\blacksquare$
