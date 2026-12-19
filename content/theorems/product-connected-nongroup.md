---
name: A connected non-group times a totally disconnected space is not a group
kind: transfer
operator: product
clauses:
  - [~arg1.connected, arg1.admits-topological-group-structure, ~arg2.totally-disconnected, ~result.admits-topological-group-structure]
  - [~arg2.connected, arg2.admits-topological-group-structure, ~arg1.totally-disconnected, ~result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.product_connected_nongroup
---
## Statement

If $X$ is [connected](../properties/connected.md) and does not
[admit a topological group structure](../properties/admits-topological-group-structure.md), and
$Z$ is [totally disconnected](../properties/totally-disconnected.md), then $X \times Z$ admits no
topological group structure. The same holds with the factors exchanged.

## Proof

Suppose $X \times Z$ is a topological group with identity $(x_0, z_0)$. The connected component of a
point of a product is the product of the components of its coordinates, so the component of the
identity is $X \times \{z_0\}$. The component of the identity is a subgroup, and a subgroup with the
subspace topology is a topological group. Since $X \times \{z_0\}$ is homeomorphic to $X$, the space
$X$ admits a topological group structure, a contradiction. $\blacksquare$
