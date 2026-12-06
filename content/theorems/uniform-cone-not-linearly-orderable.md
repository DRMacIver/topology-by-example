---
name: Uniform-height cones over infinite spaces are not linearly orderable
kind: transfer
operator: uniform-cone
clauses:
  - [arg1.finite, ~result.linearly-orderable]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_linearlyOrderable_of_not_finite
lean_proof: "fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_linearlyOrderable_of_not_finite hnp hq"
---
## Statement

If $X$ is not [finite](../properties/finite.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not [linearly orderable](../properties/linearly-orderable.md).

## Proof

Choose three distinct points $x_1, x_2, x_3 \in X$. The three rays $\{x_i\} \times (0, 1]$ lie in distinct connected components of $C_u(X) \setminus \{v\}$, whereas in any linearly ordered space removing a single point leaves at most two connected pieces, $\{z : z < v\}$ and $\{z : v < z\}$. $\blacksquare$
