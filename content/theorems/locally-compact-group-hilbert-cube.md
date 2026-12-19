---
name: Infinite-dimensional first-countable locally compact Hausdorff groups contain the Hilbert cube
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_hilbertCube
concerns:
  properties: [locally-compact, t2, first-countable, admits-topological-group-structure, finite-dimensional]
  spaces: [hilbert-cube]
references:
  - {source: hofmann-morris-2000-dimension, locator: 'Theorem 4.2', note: 'the more general cube theorem for homogeneous spaces of locally compact groups'}
---
## Statement

Every [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group $G$ which is
[not finite-dimensional](../properties/finite-dimensional.md)
contains a closed copy of the [Hilbert cube](../spaces/hilbert-cube/index.md).

## Proof

Suppose there is no such copy. By the
[open subgroup theorem](locally-compact-group-open-normalizer.md)
there is an open subgroup $A$ with a compact totally disconnected
normal subgroup $N$ such that $A/N$ has no small subgroups.

The projection $p:A\to A/N$ is open since the inverse image of the
image of an open set is a union of its translates. The quotient is
Hausdorff since $N$ is closed, and locally compact since compact
neighbourhoods map to compact neighbourhoods. It therefore has
[finite covering dimension](locally-compact-group-no-small-subgroups-dimension.md).

Choose a compact neighbourhood $X$ of $1$ in $G$ contained in $A$.
The fibres of $p|_X$ are subspaces of translates of $N$, so they
are totally disconnected. The [dimension bound for light maps](light-map-dimension-bound.md)
gives finite covering dimension of $X$. A
[compact neighbourhood bounds the dimension of the group](locally-compact-group-neighbourhood-dimension.md),
contradicting the hypothesis. $\blacksquare$
