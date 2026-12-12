---
name: Sums distinguished by commutativity preserve torsion homeomorphism groups
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg2.abelian-homeomorphism-group, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, arg1.abelian-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.sum_torsion_of_inv
lean_proof: "fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))"
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
If both homeomorphism groups are [torsion](../properties/torsion-homeomorphism-group.md), so is $\operatorname{Homeo}(X\sqcup Y)$.

## Proof

Every homeomorphism of the sum onto itself [preserves both summands](sum-abelian-summand-invariance.md).
Restriction thus identifies $\operatorname{Homeo}(X\sqcup Y)$ with the direct product of the two homeomorphism groups, since any two homeomorphisms on the summands combine to one on the sum. If the two restrictions have orders $m$ and $n$, raising the homeomorphism to the power $mn$ gives the identity on both summands. $\blacksquare$
