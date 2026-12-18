---
name: Path-connected subspaces of biconnected spaces
kind: general
concerns:
  properties: [biconnected, path-connected, contractible, has-dispersion-point]
status: lean
lean: TopologyByExample.BiconnectedSpace.contractible_subspace
---
## Statement

Every nonempty [path-connected](../properties/path-connected.md) subspace
of a [biconnected](../properties/biconnected.md) space is
[contractible](../properties/contractible.md). In particular this holds
in any space with a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Let $Y$ be such a subspace. It is connected, and any partition of $Y$
into connected sets gives disjoint connected sets in the ambient space.
By [biconnectedness](disjoint-connected-subsets-of-biconnected.md)
at most one of them has more than one point. Thus $Y$ itself is
biconnected, so [it contracts](nonempty-path-connected-biconnected-implies-contractible.md).

The last assertion follows because a
[dispersion point implies biconnectedness](dispersion-point-implies-biconnected.md). $\blacksquare$
