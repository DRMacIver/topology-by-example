---
name: A homotopy unit in countably compact normal Alexandrov spaces of size $\aleph_1$
kind: implication
hypotheses: [alexandrov, countably-compact, normal, cardinality-aleph-one]
conclusion: h-space
status: lean
lean: TopologyByExample.PointedContractions.admitsHSpace_of_aleph_one
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md)
[Alexandrov space](../properties/alexandrov.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

The space is nonempty, so choose a point $e$ and let $C$ be its connected
component. The space is [locally path connected](alexandrov-implies-locally-path-connected.md),
hence [locally connected](locally-path-connected-implies-locally-connected.md),
so $C$ is [open](locally-connected-implies-open-components.md) as well as
closed. As the space is a normal [P-space](alexandrov-implies-p-space.md),
[$C$ is ultraconnected](normal-p-space-ultraconnected-components.md).

The closed subspace $C$ inherits countable compactness. It is Alexandrov
by taking traces of open sets, and has size at most $\aleph_1$.
Thus $C$ admits a
[contraction fixing $e$](alexandrov-countably-compact-ultraconnected-small-pointed-contractions.md).
A [pointed contraction of a clopen subspace](clopen-pointed-contraction-h-space.md)
gives the whole space an H-space structure. $\blacksquare$
