---
name: Discrete spaces with a countable homeomorphism group are finite
kind: implication
hypotheses:
- discrete
- countable-homeomorphism-group
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.discrete_countableHomeo_finite
---
## Statement

Every [discrete](../properties/discrete.md) space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

An infinite discrete space contains a copy of $\mathbb{N}$, and independently swapping or fixing the pairs $(2n, 2n+1)$ embeds $\{0,1\}^{\mathbb{N}}$ into $\operatorname{Homeo}(X)$, which is uncountable. $\blacksquare$
