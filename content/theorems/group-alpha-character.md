---
name: 'A group of pointwise countable type has each $\alpha$-property exactly when its character is below $\mathfrak b$'
kind: general
concerns:
  properties: [pointwise-countable-type, admits-topological-group-structure, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.character_iff
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md).
For each $k\in\{1,1.5,2,3,4\}$, $G$ satisfies $\alpha_k$ if and only if
its character is less than the
[bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$.

## Proof

*Small character gives all five properties.* Local bases of size
uniformly below $\mathfrak b$
[give $\alpha_1$](character-bounding-number-alpha-one.md).
The other properties follow from
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md).

*Each property bounds the character.* By the same implications it
suffices to assume $\alpha_4$. Take a
[compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
It [inherits $\alpha_4$](alpha-properties-hereditary.md), so
[$w(K)<\mathfrak b$](compact-group-alpha-weight.md). The
[subgroup character bound](group-character-from-subgroup.md) yields
$\chi(G)\le w(K)$. $\blacksquare$
