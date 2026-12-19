---
name: The Rothberger property of the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.omega-rothberger, result.rothberger]
  - [~result.rothberger, result.omega-rothberger]
  - [~arg1.completely-regular, ~result.rothberger, arg1.omega-rothberger]
status: lean
lean: TopologyByExample.FreeTopGroup.selection_criteria
---
## Statement

If $X$ is [$\omega$-Rothberger](../properties/omega-rothberger.md),
then its [free topological group](../operators/free-topological-group.md)
$F(X)$ is [Rothberger](../properties/rothberger.md). Whenever $F(X)$ is
Rothberger, it is itself $\omega$-Rothberger. If $X$ is
[completely regular](../properties/completely-regular.md), then the
Rothberger property of $F(X)$ also implies that $X$ is $\omega$-Rothberger.

## Proof

The generator map is continuous, so the $\omega$-Rothberger property
[passes to $F(X)$](generated-group-omega-selection.md) and
[implies the Rothberger property](omega-rothberger-implies-rothberger.md).

Every continuous real function on $X$ extends to a continuous
homomorphism on $F(X)$. Thus if $F(X)$ is Rothberger, it is
[$\omega$-Rothberger](generated-group-real-lifts-selection.md).
For completely regular $X$, [testing on positive words](group-real-lifts-omega-selection.md)
gives the $\omega$-Rothberger property on $X$ itself. $\blacksquare$
