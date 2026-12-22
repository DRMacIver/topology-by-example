---
name: Nonempty normal Lindelöf Alexandrov spaces admit H-space structures
kind: implication
hypotheses: [alexandrov, normal, lindelof, ~empty-space-property]
conclusion: h-space
status: lean
lean: TopologyByExample.PointedContractions.admitsHSpace_of_lindelof
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[normal](../properties/normal.md) [Lindelöf](../properties/lindelof.md)
[Alexandrov space](../properties/alexandrov.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Choose a point $e$ and let $C$ be its connected component.
The space is [locally path connected](alexandrov-implies-locally-path-connected.md),
hence [locally connected](locally-path-connected-implies-locally-connected.md),
so $C$ is [open](locally-connected-implies-open-components.md) as well as
closed. The space is a [P-space](alexandrov-implies-p-space.md), so
[$C$ is ultraconnected](normal-p-space-ultraconnected-components.md).

As a closed subspace, $C$ is Lindelöf, and it inherits the Alexandrov
property by taking traces of open sets. It therefore has a
[contraction fixing $e$](alexandrov-lindelof-ultraconnected-pointed-contractions.md).
A [pointed contraction of a clopen subspace](clopen-pointed-contraction-h-space.md)
supplies the required multiplication. $\blacksquare$
