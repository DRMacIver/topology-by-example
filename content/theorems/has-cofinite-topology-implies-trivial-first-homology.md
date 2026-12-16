---
name: 'Spaces with the cofinite topology have trivial first homology'
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.HasCofiniteTopology.trivialFirstHomology
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

If all paths are constant, use [total path disconnectedness](totally-path-disconnected-implies-trivial-first-homology.md).
Otherwise the space is [weakly contractible](cofinite-nonconstant-path-implies-weakly-contractible.md),
hence [simply connected](weakly-contractible-implies-simply-connected.md)
and therefore has [trivial first homology](simply-connected-implies-trivial-first-homology.md). $\blacksquare$
