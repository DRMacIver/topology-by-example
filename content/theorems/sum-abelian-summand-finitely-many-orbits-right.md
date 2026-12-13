---
name: Sums distinguished by commutativity reflect finitely many orbits to the right
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg2.abelian-homeomorphism-group, ~result.finitely-many-orbits, arg1.abelian-homeomorphism-group, arg2.finitely-many-orbits]
status: lean
lean: TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
lean_proof: "fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)"
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
If $X\sqcup Y$ has [finitely many orbits](../properties/finitely-many-orbits.md), then so does $Y$.

## Proof

Every homeomorphism of the sum onto itself [preserves both summands](sum-abelian-summand-invariance.md).
The orbits in $Y$ are therefore exactly the orbits of the sum lying in that summand, since each homeomorphism of $Y$ extends by the identity. There can be only finitely many such orbits. $\blacksquare$
