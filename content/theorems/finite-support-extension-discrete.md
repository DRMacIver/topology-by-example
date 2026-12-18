---
name: Finite support extensions of discrete spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.discrete, result.alexandrov]
  - [~arg1.discrete, result.semiregular]
  - [~arg1.discrete, result.t0]
  - [~arg1.discrete, result.anticompact]
status: lean
lean: TopologyByExample.FiniteSupportExtension.alexandrov_of_discrete
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.alexandrov_of_discrete,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.semiregular_of_discrete,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.t0_of_discrete,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.anticompact_of_discrete⟩
---
## Statement

The [finite support extension](../operators/finite-support-extension.md) of a
[discrete](../properties/discrete.md) space is [Alexandrov](../properties/alexandrov.md),
[semiregular](../properties/semiregular.md), [T₀](../properties/t0.md) and
[anticompact](../properties/anticompact.md).

## Proof

Each original point is isolated. The least neighbourhood of a vertex $v_A$
consists of the original points of $A$ and all $v_B$ with $B \subseteq A$.
These least neighbourhoods are finite and distinct, so the space is Alexandrov
and T₀. They cover each compact subset by finitely many finite sets.

Each least neighbourhood $U$ is regular open. Indeed, every point outside $U$
has an isolated point outside $U$ in its least neighbourhood. For an original
point take the point itself. For a vertex outside an original singleton take
$v_\varnothing$. For $v_B$ outside the least neighbourhood of $v_A$ take any
original point in $B \setminus A$. Such an isolated point misses the closure
of $U$, so the point outside $U$ cannot be interior to that closure. $\blacksquare$
