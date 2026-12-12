---
name: Sums distinguished by commutativity preserve compact-open group continuity
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg2.abelian-homeomorphism-group, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, arg1.abelian-homeomorphism-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv
lean_proof: "fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))"
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
If both homeomorphism groups are [topological groups in the compact-open topology](../properties/compact-open-homeo-group.md), so is $\operatorname{Homeo}(X\sqcup Y)$.

## Proof

Every homeomorphism of the sum onto itself [preserves both summands](sum-abelian-summand-invariance.md).
Restriction thus identifies $\operatorname{Homeo}(X\sqcup Y)$ with the direct product of the two homeomorphism groups, since any two homeomorphisms on the summands combine to one on the sum. This identification is a homeomorphism for the compact-open topologies. A condition $h(K)\subseteq U$ on a compact set $K$ and an open set $U$ splits into the two conditions on their traces, with each trace of $K$ compact since the summands are closed. Conversely each condition on one factor gives a condition on the sum since the summands are open. Composition and inversion are continuous coordinatewise. $\blacksquare$
