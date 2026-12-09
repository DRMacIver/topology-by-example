---
name: Countable powers of spaces with at least two points have large non-abelian non-torsion
  homeomorphism groups
kind: transfer
operator: countable-power
conditions:
- arg1.nontrivial
clauses:
- - ~result.countable-homeomorphism-group
- - ~result.torsion-homeomorphism-group
- - ~result.abelian-homeomorphism-group
- - ~result.uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.countablePower_not_countableHomeo
lean_proof: ⟨TopologyByExample.HomeoGroups.countablePower_not_countableHomeo, TopologyByExample.HomeoGroups.countablePower_not_torsion,
  TopologyByExample.HomeoGroups.countablePower_not_abelian, TopologyByExample.HomeoGroups.countablePower_not_uniquelyHomogeneous⟩
---
## Statement

For any space $X$ with at least two points, the countable power $X^{\mathbb{N}}$ has an uncountable, non-torsion, non-abelian homeomorphism group and is not [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Permutations of the index set $\mathbb{N}$ act faithfully by autohomeomorphisms of $X^{\mathbb{N}}$ whenever $|X| \ge 2$, embedding the full symmetric group $S_{\mathbb{N}}$ into $\operatorname{Homeo}(X^{\mathbb{N}})$ while fixing every constant sequence. $\blacksquare$
