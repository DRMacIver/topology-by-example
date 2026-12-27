---
name: Infinite path connected Toronto spaces are hyperconnected
kind: implication
hypotheses: [toronto, path-connected, ~finite]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.TorontoSpace.hyperconnected_of_pathPreconnected
---
## Statement

An infinite [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) is
[hyperconnected](../properties/hyperconnected.md).

## Proof

If $X$ fails T₁ then it is
[hereditarily connected](toronto-not-t1-not-finite-implies-hereditarily-connected.md),
hence [hyperconnected](hereditarily-connected-implies-hyperconnected.md).

Suppose $X$ is T₁. An isolated point would be a clopen singleton,
contrary to [connectedness](path-connected-implies-connected.md).
The complement of each nonempty open set therefore has
[cardinality less than $|X|$](toronto-small-closed.md). The union
of two such complements still has cardinality less than $|X|$,
so the two open sets meet. $\blacksquare$
