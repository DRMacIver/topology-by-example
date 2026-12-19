---
name: The Rothberger property of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.omega-rothberger, result.rothberger]
  - [~result.rothberger, result.omega-rothberger]
  - [~arg1.completely-regular, ~result.rothberger, arg1.omega-rothberger]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.selection_criteria
---
## Statement

If $X$ is [$\omega$-Rothberger](../properties/omega-rothberger.md),
then its [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is [Rothberger](../properties/rothberger.md). Whenever $A(X)$ is
Rothberger, it is itself $\omega$-Rothberger. If $X$ is
[completely regular](../properties/completely-regular.md), then the
Rothberger property of $A(X)$ also implies that $X$ is $\omega$-Rothberger.

## Proof

The generator map is continuous, so the $\omega$-Rothberger property
[passes to $A(X)$](generated-group-omega-selection.md) and
[implies the Rothberger property](omega-rothberger-implies-rothberger.md).

The additive group of the reals is abelian, so every continuous real
function on $X$ extends to a continuous homomorphism on $A(X)$.
Thus if $A(X)$ is Rothberger, it is
[$\omega$-Rothberger](generated-group-real-lifts-selection.md).
For completely regular $X$, [testing on positive words](group-real-lifts-omega-selection.md)
gives the $\omega$-Rothberger property on $X$ itself. $\blacksquare$
