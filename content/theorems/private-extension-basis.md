---
name: Regular open sets in the private extension
kind: transfer
operator: private-extension
clauses:
  - [result.semiregular]
  - [~arg1.countable, result.countable]
  - [~arg1.t0, result.t0]
status: lean
lean: TopologyByExample.PrivateExtension.open_leaf
lean_proof: >-
  ⟨inferInstance, fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance⟩
---
## Statement

The [private extension](../operators/private-extension.md) is semiregular.
It preserves countability and the $T_0$ property.

## Proof

For $U$ open in $X$, every point outside $E(U)$ is either an isolated
point outside $E(U)$ or has such a point in every neighbourhood. Hence
$E(U)$ is regular open. A singleton consisting of a leaf is also regular
open, since every original point has two different leaves. Together these
sets form a basis.

The extension has three points for each original point. Open sets
$E(U)$ distinguish original points whenever $U$ does, and an isolated
point is distinguished from every other point by its singleton. $\blacksquare$
