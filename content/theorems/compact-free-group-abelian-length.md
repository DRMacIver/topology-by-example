---
name: Bounded abelian word length on compact subsets of free groups
kind: general
concerns:
  operators: [free-topological-group, free-abelian-topological-group]
  properties: [compact, tychonoff-space]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.isCompact_subset_wordStage
---
## Statement

Let $X$ be [Tychonoff](../properties/tychonoff-space.md). Every compact
subset of the [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is contained in some $W_n$, the set of words of length at most $n$.
For a compact subset of the [free topological group](../operators/free-topological-group.md)
$F(X)$, the same bound holds for the lengths of its images in $A(X)$
under abelianisation.

## Proof

The [word length](free-abelian-group-word-length.md) in $A(X)$ is the norm
of the corresponding evaluation functional. These norms are
[bounded on compact sets](free-group-bounded-evaluations.md), so a single
integer bounds all the lengths. Abelianisation is continuous, hence takes
compact sets to compact sets. $\blacksquare$
