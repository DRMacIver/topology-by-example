---
name: 'Compactness from the homeomorphism group of a scattered $k_1$-space'
kind: implication
hypotheses: [t2, k1-space, scattered, compact-open-homeo-group, ~discrete]
conclusion: compact
status: lean
lean: TopologyByExample.IsolatedSequences.compact_scattered
---
## Statement

A nondiscrete scattered Hausdorff [$k_1$-space](../properties/k1-space.md)
whose homeomorphism group is a topological group in the compact-open
topology is compact.

## Proof

The isolated points form a dense set $D$, since each nonempty open
subspace has an isolated point. If $S\subseteq D$ is not closed in
the space, some compact set $K$ has $S\cap K$ nonclosed in $K$.
This intersection is infinite since finite sets are closed.

The compact Hausdorff space $K$ is scattered, so it is
[sequentially compact](compact-t2-scattered-implies-sequentially-compact.md).
Choose a sequence of distinct points in $S\cap K$ and pass to
a convergent subsequence. The [criterion for nonclosed sets](dense-isolated-compact-open-detection.md)
now gives compactness. $\blacksquare$
