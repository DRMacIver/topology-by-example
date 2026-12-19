---
name: Meta-Lindelöf core-compact locally pseudometrizable spaces have a σ-locally finite base
kind: implication
hypotheses: [meta-lindelof, core-compact, locally-pseudometrizable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_of_coreCompact_locallyPseudoMetrizable_metaLindelof
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[core-compact](../properties/core-compact.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space has a [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Core-compactness and local pseudometrizability give
[second countable open neighbourhoods](core-compact-locally-pseudometrizable-weakly-lindelof-implies-countable-pi-weight.md).
Choose a point-countable open refinement and discard the empty set. Its members are
still second countable and therefore separable. Each member meets only
countably many others, since every member meeting it meets a fixed
countable dense subset of it.

Each component of the intersection graph is therefore countable, by
counting the vertices reachable in finitely many steps from one vertex.
Taking unions within components gives a partition into open sets.
Each part has a countable base obtained by combining the bases of its
members. Number these basic sets separately in each part, without
repetition. The sets with a given number form a locally finite family,
since each part meets at most one of them. Together they form a base
for the whole space. $\blacksquare$
