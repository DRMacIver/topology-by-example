---
name: 'Compactness in sequential spaces with dense isolated points'
kind: general
concerns:
  properties: [compact-open-homeo-group, sequential, t2, compact, discrete]
status: lean
lean: TopologyByExample.IsolatedSequences.compact_sequential
---
## Statement

Let $X$ be a nondiscrete sequential Hausdorff space whose isolated
points are dense. If its homeomorphism group is a topological
group in the compact-open topology, then $X$ is compact.

## Proof

A nonclosed set contains a sequence converging outside it, by
sequentiality. The sequence has infinitely many distinct values,
since a finite set would be closed. Pass to a subsequence of
distinct terms and apply the [criterion for nonclosed sets](dense-isolated-compact-open-detection.md). $\blacksquare$
