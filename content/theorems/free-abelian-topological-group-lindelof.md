---
name: The free abelian topological group on an ω-Lindelöf space is Lindelöf
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.omega-lindelof, result.lindelof]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.lindelof_of_omega
---
## Statement

If $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md), then its
[free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is [Lindelöf](../properties/lindelof.md).

## Proof

Every element is a finite sum of signed basis vectors, with repetitions
allowed. Apply the [word image theorem](topological-group-word-images.md)
to the basis map, using [Lindelöfness of the finite powers](omega-lindelof-finite-powers.md).
$\blacksquare$
