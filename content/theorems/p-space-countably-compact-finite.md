---
name: Countably compact T1 P-spaces are finite
kind: implication
hypotheses: [p-space, t1, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.PSpace.finite_of_countablyCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1
---
## Statement

Every [countably compact](../properties/countably-compact.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [finite](../properties/finite.md).

## Proof

Suppose for a contradiction that $X$ is infinite, and choose a countably infinite subset $A \subseteq X$. Because $X$ is a T₁ P-space, $A$ is [closed](p-space-countable-closed.md), so $A$ is countably compact as a closed subspace of $X$. On the other hand, $A$ is a countable T₁ [P-space](p-space-subspace.md), hence [discrete](p-space-countable-discrete.md). The countable open cover $\{\{a\} : a \in A\}$ of $A$ has no finite subcover, a contradiction. $\blacksquare$
