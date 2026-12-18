---
name: Bases and separation in the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.countable, result.countable]
  - [~arg1.second-countable, result.second-countable]
  - [~arg1.discrete, result.alexandrov]
  - [~arg1.t1, result.t0]
status: lean
lean: TopologyByExample.FiniteUpper.open_box
lean_proof: >-
  ⟨fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance,
  fun h ↦ @TopologyByExample.FiniteUpper.alexandrov X _ h,
  fun h ↦ by let := h; exact inferInstance⟩
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) preserves
countability and second countability. It is Alexandrov when $X$ is
discrete and $T_0$ when $X$ is $T_1$.

## Proof

A countable set has only countably many finite subsets. Given a countable
basis for $X$, take the boxes of all finite unions of basis elements.
These form a countable basis for $H(X)$, since for $A\in\Box U$ we need
only one basis element inside $U$ for each point of $A$.

If $X$ is discrete, $\Box A$ is the least open neighbourhood of $A$.
If $X$ is $T_1$, two distinct finite sets are distinguished by
$\Box(X\setminus\{x\})$ for any $x$ in their symmetric difference. $\blacksquare$
