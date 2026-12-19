---
name: The Menger property of the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.omega-menger, result.menger]
  - [~result.menger, result.omega-menger]
  - [~arg1.completely-regular, ~result.menger, arg1.omega-menger]
status: lean
lean: TopologyByExample.FreeTopGroup.selection_criteria
---
## Statement

If $X$ is [$\omega$-Menger](../properties/omega-menger.md), then its
[free topological group](../operators/free-topological-group.md) $F(X)$
is [Menger](../properties/menger.md). Whenever $F(X)$ is Menger, it
is itself $\omega$-Menger. If $X$ is
[completely regular](../properties/completely-regular.md), then
the Menger property of $F(X)$ also implies that $X$ is $\omega$-Menger.

## Proof

The generator map is continuous, so the $\omega$-Menger property
[passes to $F(X)$](generated-group-omega-selection.md) and
[implies the Menger property](omega-menger-implies-menger.md).

Every continuous real function on $X$ extends to a continuous
homomorphism on $F(X)$. Thus if $F(X)$ is Menger, it is
[$\omega$-Menger](generated-group-real-lifts-selection.md).
For completely regular $X$, [testing on positive words](group-real-lifts-omega-selection.md)
gives the $\omega$-Menger property on $X$ itself. $\blacksquare$
