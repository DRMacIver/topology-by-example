---
name: Infinite Toronto spaces that fail hyperconnectedness have isolated points
kind: implication
hypotheses: [toronto, ~hyperconnected, ~finite]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.TorontoSpace.isolated_of_not_hyperconnected
cross_ids:
  pi-base: [T000898]
---
## Statement

Every infinite [Toronto](../properties/toronto.md) space that is not
[hyperconnected](../properties/hyperconnected.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Choose disjoint nonempty open sets $U,V$ in the space $X$. If
$|U|=|X|$, adjoin one point of $V$ to $U$. Otherwise $X\setminus U$
has cardinality $|X|$ since $X$ is infinite, and we adjoin one point
of $U$ to $X\setminus U$. In either case the added point is isolated
in the resulting subspace, which is homeomorphic to $X$. $\blacksquare$
