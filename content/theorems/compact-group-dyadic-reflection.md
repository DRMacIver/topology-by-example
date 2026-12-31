---
name: 'Dyadic reflection of a compact group'
kind: general
concerns:
  properties: [compact, admits-topological-group-structure, dyadic]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.dyadic_reflection
---
## Statement

Let $G$ be a [compact](../properties/compact.md)
[topological group](../properties/admits-topological-group-structure.md).
Its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $Q$
is [dyadic](../properties/dyadic.md), has the same weight as $G$, and
embeds in $G$ as a dense subspace by a section of the quotient map.

## Proof

The quotient is compact and
[admits a group structure](kolmogorov-quotient-admits-topological-group-structure.md).
It is Hausdorff since it is $T_0$ and
[completely regular](admits-group-implies-completely-regular.md).
The [compact group theorem](compact-t2-topological-group-implies-dyadic.md)
therefore gives dyadicity.

Write $q:G\to Q$ for the quotient map. Every open set in $G$ is the
inverse image of an open set in $Q$. Hence a section of $q$ is a
topological embedding whose image meets every nonempty open set.
A base on $Q$ pulls back to a base on $G$, and a base on $G$ restricts
to a base on the embedded copy of $Q$. This proves equality of the
weights. $\blacksquare$
