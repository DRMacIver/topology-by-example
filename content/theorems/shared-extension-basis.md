---
name: Regular open sets in a shared extension
kind: transfer
operator: shared-extension
clauses:
  - [result.semiregular]
  - [result.has-isolated-point]
  - [~result.hyperconnected]
  - [~arg1.countable, result.countable]
  - [~arg1.t0, result.t0]
status: lean
lean: TopologyByExample.SharedExtension.not_hyperconnected
lean_proof: >-
  ⟨inferInstance, inferInstance, TopologyByExample.SharedExtension.not_hyperconnected,
  fun h ↦ by let := h; exact inferInstance, fun h ↦ by let := h; exact inferInstance⟩
---
## Statement

The [shared extension](../operators/shared-extension.md) is semiregular,
has isolated points and fails hyperconnectedness. It preserves countability
and the $T_0$ property.

## Proof

The distinct shared points have disjoint open singletons. Each added
singleton is regular open. Indeed, every neighbourhood of an original
point contains infinitely many isolated points, so cannot lie in the
closure of a singleton.

For $U$ open in $X$, any original point $x$ outside $E(U)$ has its
isolated leaf outside $E(U)$. This leaf belongs to every neighbourhood
of $x$ and misses the closure of $E(U)$. Every added point outside
$E(U)$ is itself isolated. Thus $E(U)$ is regular open as well.

The extension of a countable space is countable by construction.
The sets $E(U)$ preserve distinctions between original points, and an
added point is distinguished from every other point by its open singleton.
$\blacksquare$
