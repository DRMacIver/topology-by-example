---
name: Lindelöfness of the free abelian group gives ω-Lindelöfness of the generators
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.completely-regular, ~result.lindelof, arg1.omega-lindelof]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.omega_of_lindelof
---
## Statement

Suppose $X$ is [completely regular](../properties/completely-regular.md)
and its [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is [Lindelöf](../properties/lindelof.md). Then $X$ is
[$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

The additive real group is abelian, so the universal property extends every
continuous real function on $X$ to a continuous homomorphism on $A(X)$.
Apply the [real homomorphism criterion](lindelof-group-real-lifts-omega-cover.md)
to the basis map. $\blacksquare$
