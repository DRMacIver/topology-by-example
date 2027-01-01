---
name: 'A cube test for the transversal dichotomies in groups of pointwise countable type'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, admits-topological-group-structure, alpha-1, pointwise-countable-type]
status: lean
lean: TopologyByExample.Alpha.Transversal.group_criterion
---
## Statement

Write $2^{\mathfrak b}$ for the product of $\mathfrak b$ copies of the
discrete two-point space, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
For a [topological group](../properties/admits-topological-group-structure.md)
$G$ of [pointwise countable type](../properties/pointwise-countable-type.md)
the following conditions are equivalent.

1. $G$ has the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
2. $G$ has the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
3. $G$ contains no topological copy of $2^{\mathfrak b}$.
4. $\chi(G)<\mathfrak b$.

Here $\chi(G)$ is the least infinite cardinal bounding the sizes of
local bases one can choose at the points of $G$. Write $w(K)$ for the
least infinite cardinal bounding the size of a base of $K$.

## Proof

*Necessity.* Either dichotomy [excludes the cube](transversal-cube.md).
Choose a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
If $G$ omits the cube, so does $K$. Hence
[$w(K)<\mathfrak b$](transversal-cube-compact-group.md).
The [subgroup estimate](group-character-from-subgroup.md)
gives $\chi(G)\le w(K)$.

*Sufficiency.* Under the character bound
[all five $\alpha$-properties hold](group-alpha-character.md).
Now $\alpha_{1.5}$ implies the
[full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md),
and $\alpha_3$ implies the
[partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md). $\blacksquare$
