---
name: Lindelöfness of the free topological group gives ω-Lindelöfness of the generators
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.completely-regular, ~result.lindelof, arg1.omega-lindelof]
status: lean
lean: TopologyByExample.FreeTopGroup.omega_of_lindelof
---
## Statement

Suppose $X$ is [completely regular](../properties/completely-regular.md)
and its [free topological group](../operators/free-topological-group.md)
$F(X)$ is [Lindelöf](../properties/lindelof.md). Then $X$ is
[$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

By freeness every continuous real function on $X$ extends to a continuous
homomorphism on $F(X)$. The [real homomorphism criterion](lindelof-group-real-lifts-omega-cover.md)
therefore applies to the generator map. $\blacksquare$
