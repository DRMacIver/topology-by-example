---
name: Compact Hausdorff homogeneous spaces with abelian homeomorphism groups are finite
kind: implication
hypotheses: [compact, t2, homogeneous, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_finite
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[homogeneous](../properties/homogeneous.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

The empty space is finite. Otherwise the space is
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md)
and [admits a compatible group structure](compact-t2-homogeneous-abelian-homeo-implies-admits-topological-group-structure.md)
by transporting the group law along evaluation at a point and applying
[Ellis's theorem](compact-ellis.md). Hence it is
[discrete](compact-t2-uniquely-homogeneous-admits-group-implies-discrete.md).
A [discrete uniquely homogeneous space](discrete-uniquely-homogeneous-implies-finite.md)
has at most two points. $\blacksquare$
