---
name: Sums distinguished by commutativity inherit the homeomorphism fixed-point property from the right
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg2.abelian-homeomorphism-group, ~arg2.homeomorphism-fixed-point-property, arg1.abelian-homeomorphism-group, result.homeomorphism-fixed-point-property]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv
lean_proof: "fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))"
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
If $Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), so does $X\sqcup Y$.

The same holds with the two summands exchanged.

## Proof

Every homeomorphism of the sum onto itself [preserves both summands](sum-abelian-summand-invariance.md).
Its restriction to $Y$ has a fixed point, which is also a fixed point in the sum.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
