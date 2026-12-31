---
name: A sum of a discrete space and one without isolated points keeps homeomorphism groups finite, countable, abelian or torsion
kind: transfer
operator: sum
exchange: true
clauses:
  - [~arg1.discrete, arg2.has-isolated-point, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.discrete, arg2.has-isolated-point, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.discrete, arg2.has-isolated-point, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.discrete, arg2.has-isolated-point, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.DiscreteNoIsolatedSums.laws
lean_proof: "⟨fun h1 h2 h3 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hi ↦ Or.inr (TopologyByExample.HomeoGroups.DiscreteNoIsolatedSums.laws.1 h1 hi h2 h3), fun h1 h2 h3 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hi ↦ Or.inr (TopologyByExample.HomeoGroups.DiscreteNoIsolatedSums.laws.2.1 h1 hi h2 h3), fun h1 h2 h3 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hi ↦ Or.inr (TopologyByExample.HomeoGroups.DiscreteNoIsolatedSums.laws.2.2.1 h1 hi h2 h3), fun h1 h2 h3 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hi ↦ Or.inr (TopologyByExample.HomeoGroups.DiscreteNoIsolatedSums.laws.2.2.2 h1 hi h2 h3)⟩"
---
## Statement

Suppose that $X$ is [discrete](../properties/discrete.md) and $Y$
[has no isolated points](../properties/has-isolated-point.md). If the
homeomorphism groups of $X$ and $Y$ are both
[finite](../properties/finite-homeomorphism-group.md), then so is the
homeomorphism group of $X\sqcup Y$. This also holds for each of the properties
[countable](../properties/countable-homeomorphism-group.md),
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md).

The same holds with the two summands exchanged.

## Proof

A point of $X \sqcup Y$ is isolated if and only if it belongs to the summand $X$. Every self-homeomorphism of $X \sqcup Y$ preserves isolated points, so it maps $X$ onto itself and therefore restricts to self-homeomorphisms of $X$ and $Y$. Thus $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$, and each of the four group properties is closed under binary products. Exchanging the two summands changes the disjoint union only by a homeomorphism. $\blacksquare$
