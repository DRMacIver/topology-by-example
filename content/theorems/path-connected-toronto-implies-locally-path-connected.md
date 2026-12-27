---
name: Path connected Toronto spaces are locally path connected
kind: implication
hypotheses: [toronto, path-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.TorontoSpace.locallyPathConnected_of_pathPreconnected
---
## Statement

Every [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Finite spaces are [Alexandrov](finite-implies-alexandrov.md), hence
[locally path connected](alexandrov-implies-locally-path-connected.md).
An infinite Toronto space failing T₁ is
[hereditarily connected](toronto-not-t1-not-finite-implies-hereditarily-connected.md),
which also gives
[local path connectedness](hereditarily-connected-implies-locally-path-connected.md).

In the infinite T₁ case, connectedness rules out isolated points.
Each nonempty open set has
[complement of smaller cardinality](toronto-small-closed.md).
The open set therefore has the same cardinality as the whole space
and is homeomorphic to it. In particular it is path connected.
$\blacksquare$
