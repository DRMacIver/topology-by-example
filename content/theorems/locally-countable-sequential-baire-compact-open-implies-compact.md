---
name: 'Compactness and the homeomorphism group of a locally countable Baire space'
kind: implication
hypotheses: [baire, locally-countable, t2, sequential, compact-open-homeo-group, ~discrete]
conclusion: compact
status: lean
lean: TopologyByExample.IsolatedSequences.compact_baire
---
## Statement

Let $X$ be a nondiscrete locally countable sequential Hausdorff
Baire space. If its homeomorphism group is a topological group
in the compact-open topology, then $X$ is compact.

## Proof

Every nonempty open set contains a nonempty countable open set.
This cannot be a countable union of nowhere dense singletons, by
the Baire property. Since singletons are closed, some point of
the given open set is isolated. Now use the
[sequential compactness test for the homeomorphism group](dense-isolated-sequential-compact-open-group.md). $\blacksquare$
