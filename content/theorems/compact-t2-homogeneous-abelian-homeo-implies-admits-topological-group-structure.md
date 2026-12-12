---
name: Nonempty compact Hausdorff homogeneous spaces with abelian homeomorphism groups admit topological group structures
kind: implication
hypotheses: [compact, t2, homogeneous, abelian-homeomorphism-group]
conditions: [nonempty]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_admitsGroup
---
## Statement

Every nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [homogeneous](../properties/homogeneous.md)
space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Since $X$ is nonempty, choose $p\in X$. The space is
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md),
so evaluation at $p$ is a bijection from the homeomorphism group onto $X$.
Transport the group operation along this bijection. If $h_x$ is the unique
homeomorphism taking $p$ to $x$, then
$$
xy=(h_x\circ h_y)(p)=h_x(y).
$$
Thus every left translation is continuous. Since the group is abelian,
every right translation is continuous as well.
[Ellis's theorem for compact groups with separately continuous multiplication](compact-ellis.md)
now gives joint continuity of multiplication and continuity of inversion.
$\blacksquare$
