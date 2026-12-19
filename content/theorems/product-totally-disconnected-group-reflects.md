---
name: A compatible group law on a product with a totally disconnected space passes to the connected factor
kind: transfer
operator: product
clauses:
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.admits-topological-group-structure, arg2.admits-topological-group-structure]
status: lean
lean: TopologyByExample.HomeoGroups.Copies.group_of_prod
lean_proof: "fun _ _ _ ↦ TopologyByExample.HomeoGroups.Copies.group_of_prod (D := X)"
---
## Statement

Let $D$ be [totally disconnected](../properties/totally-disconnected.md)
and let $X$ be [connected](../properties/connected.md).
If $D \times X$ [admits a topological group structure](../properties/admits-topological-group-structure.md),
then so does $X$.

## Proof

Write $(d,x)$ for the identity. Its connected component is $\{d\} \times X$,
since this set is connected and the projection onto $D$ is constant on
connected sets. The identity component of a topological group is a subgroup.
Indeed, the map $(a,b) \mapsto ab^{-1}$ sends its square to a connected set
containing the identity. Thus the group structure on this component gives
a compatible group law on $X$. $\blacksquare$
