---
name: Weakly infinite-dimensional first-countable locally compact Hausdorff groups are finite-dimensional
kind: implication
hypotheses: [t2, locally-compact, first-countable, admits-topological-group-structure, weakly-infinite-dimensional]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.LocalGroup.finiteDimensional_of_weaklyInfiniteDimensional
---
## Statement

A [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space which
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Choose a compatible group operation. If the space were infinite-dimensional,
it would [contain a closed copy of the Hilbert cube](locally-compact-group-hilbert-cube.md).

Each sequence of disjoint closed pairs in this copy consists of pairs
of closed sets in the whole space. Choose partitions for them with
empty intersection. Restrict each partition and its two open sides to
the copy. This would make the Hilbert cube weakly infinite-dimensional,
contrary to [its failure of this property](../spaces/hilbert-cube/weakly-infinite-dimensional.md).
$\blacksquare$
