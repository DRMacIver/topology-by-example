---
name: A generic point in a $T_D$ space is isolated
kind: implication
hypotheses: [t-d, has-generic-point]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HasGenericPoint.isolated_of_td
---
## Statement

A [$T_D$](../properties/t-d.md) space with a
[generic point](../properties/has-generic-point.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Let $p$ be generic. Write $\{p\}=U\cap F$ with $U$ open and $F$ closed.
Since $F$ contains the dense singleton $\{p\}$, we have $F=X$.
Thus $\{p\}=U$ is open. $\blacksquare$
