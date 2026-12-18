---
name: A regular open basis for the private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [result.semiregular]
  - [~arg1.countable, result.countable]
  - [~arg1.t0, result.t0]
  - [~arg1.t1, result.t1]
status: lean
lean: TopologyByExample.FiniteLeafExtension.open_basic
lean_proof: >-
  ⟨inferInstance, fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance⟩
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is semiregular. It preserves countability and both the $T_0$ and $T_1$
properties.

## Proof

Consider $B=B(U,F)$. Each added point outside $B$ is isolated, so lies
outside $\overline B$. For an original point $x\notin U$, all the points
$d(x,n)$ are outside $\overline B$ and converge to $x$. Thus
$x\notin\operatorname{int}\overline B$. This proves that $B$ is regular
open. The remaining basis elements are clopen singletons.

There are countably many added points per original point. Open sets
in $X$ expand to open sets with the same trace, so they still distinguish
original points. Each added singleton is clopen. A closed singleton
of $X$ stays closed because $X$ is a closed subspace. $\blacksquare$
