---
name: 'Detecting compactness on nonclosed sets of isolated points'
kind: general
concerns:
  properties: [compact-open-homeo-group, t2, compact, discrete]
status: lean
lean: TopologyByExample.IsolatedSequences.compact_of_detection
---
## Statement

Let $X$ be a nondiscrete Hausdorff space with
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
and a dense set $D$ of isolated points. Suppose any subset of $D$
that is not closed in $X$ contains a sequence of distinct points
converging in $X$. Then $X$ is compact.

## Proof

The set $D$ itself is not closed since $X$ is nondiscrete. Choose
a sequence of distinct points in $D$ converging in $X$. If an
infinite subset of $D$ were closed in $X$, choose a second
sequence of distinct points there. This sequence is locally
finite, since each point of that closed subset has an open
singleton. The two sequences contradict the
[shift obstruction](isolated-sequences-not-compact-open-homeo-group.md).

Thus every infinite subset of $D$ satisfies the sequence
hypothesis, and the [compactness criterion](dense-isolated-compact-open-group.md)
applies. $\blacksquare$
