---
name: Uniquely homogeneous discrete spaces have an abelian homeomorphism group
kind: implication
hypotheses:
- discrete
- uniquely-homogeneous
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_abelian
---
## Statement

Every [discrete](../properties/discrete.md) [uniquely homogeneous](../properties/uniquely-homogeneous.md) space has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Unique homogeneity on a discrete space forces $|X| \le 2$, so $\operatorname{Homeo}(X)$ embeds into $S_2 \cong \mathbb{Z}/2\mathbb{Z}$ and is abelian. $\blacksquare$
