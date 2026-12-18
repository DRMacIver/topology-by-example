---
name: Paths and points in a private star
kind: transfer
operator: private-star
clauses:
  - [result.path-connected]
  - [~arg1.countable, result.countable]
  - [~arg1.t0, result.t0]
status: lean
lean: TopologyByExample.PrivateStar.open_singleton
lean_proof: >-
  ⟨inferInstance, fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance⟩
---
## Statement

The [private star](../operators/private-star.md) is path connected.
It preserves countability and the $T_0$ property.

## Proof

Each $x$ is joined to either leaf by a path taking value $x$ at
zero and the leaf at all positive times. This is continuous because
every neighbourhood of $x$ contains the leaf. The same construction
joins $r$ to $x_1$, so every point can be joined to $r$.

There are just two leaves per original point and one root.
Open sets of the private extension distinguish its points when $X$
is $T_0$, and the extension itself is open and excludes $r$.
$\blacksquare$
