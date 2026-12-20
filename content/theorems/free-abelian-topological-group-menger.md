---
name: The Menger property of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.omega-menger, result.menger]
  - [~result.menger, result.omega-menger]
  - [~arg1.completely-regular, ~result.menger, arg1.omega-menger]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.selection_criteria
---
## Statement

If $X$ is [$\omega$-Menger](../properties/omega-menger.md), then its
[free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$
is [Menger](../properties/menger.md). Whenever $A(X)$ is Menger, it
is itself $\omega$-Menger. If $X$ is
[completely regular](../properties/completely-regular.md), then
the Menger property of $A(X)$ also implies that $X$ is $\omega$-Menger.

## Proof

The generator map is continuous, so the $\omega$-Menger property
[passes to $A(X)$](generated-group-omega-selection.md) and
[implies the Menger property](omega-menger-implies-menger.md).

The additive group of the reals is abelian, so every continuous real
function on $X$ extends to a continuous homomorphism on $A(X)$.
Thus if $A(X)$ is Menger, it is
[$\omega$-Menger](generated-group-real-lifts-selection.md).
For completely regular $X$, [testing on positive words](group-real-lifts-omega-selection.md)
gives the $\omega$-Menger property on $X$ itself. $\blacksquare$
