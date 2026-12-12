---
name: Compact Hausdorff uniquely homogeneous spaces admitting a topological group structure are discrete
kind: implication
hypotheses: [compact, t2, uniquely-homogeneous, admits-topological-group-structure]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.compact_t2_uniquelyHomogeneous_admitsGroup_discrete
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
is [discrete](../properties/discrete.md).

## Proof

Fix a compatible group structure on $X$. Inversion is a homeomorphism
fixing the identity, so unique homogeneity forces $x^{-1}=x$ for every $x$.
Thus $x^2=1$ and $xy=(xy)^{-1}=y^{-1}x^{-1}=yx$.

If $X$ has just one point it is discrete. Otherwise choose $g\ne 1$.
Since the group is compact Hausdorff and abelian,
[a continuous character](compact-abelian-characters-separate.md)
$\chi$ satisfies $\chi(g)\ne 1$. For all $x$ we have $\chi(x)^2=1$,
so the fibres of $1$ and $-1$ are disjoint nonempty closed sets covering
$X$. Thus $X$ is disconnected, and
[disconnected uniquely homogeneous spaces are discrete](uniquely-homogeneous-not-connected-implies-discrete.md).
$\blacksquare$
