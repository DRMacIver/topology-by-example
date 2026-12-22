---
name: Nonhomogeneity of sums distinguished by commutativity
kind: transfer
operator: sum
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.connected, ~arg2.abelian-homeomorphism-group, ~result.homogeneous, arg1.abelian-homeomorphism-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv
lean_proof: "fun hc ha h0 ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := ha; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn) h0"
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
If both spaces are nonempty, then $X\sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

The same holds with the two summands exchanged.

## Proof

Every homeomorphism of the sum onto itself [preserves both summands](sum-abelian-summand-invariance.md).
Consequently a point of $X$ cannot be sent to a point of $Y$.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
