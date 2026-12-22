---
name: Isolated points in a private extension
kind: transfer
operator: private-extension
conditions: [arg1.nonempty]
clauses:
  - [result.has-isolated-point]
  - [~result.hyperconnected]
  - [~result.t1]
status: lean
lean: TopologyByExample.PrivateExtension.not_t1
lean_proof: >-
  ⟨inferInstance, TopologyByExample.PrivateExtension.not_hyperconnected,
  TopologyByExample.PrivateExtension.not_t1⟩
---
## Statement

The [private extension](../operators/private-extension.md) of a nonempty
space has isolated points and is neither hyperconnected nor $T_1$.

## Proof

The leaves of $x\in X$ give disjoint open singletons, each meeting
every neighbourhood of $x$. $\blacksquare$
