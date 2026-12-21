---
name: The dyadic double step function quotient with a Fréchet–Urysohn extension
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.DyadicBlocks.finiteRational}
lean:
  type: TopologyByExample.DyadicBlocks.Space
  module: TopologyByExample.Spaces.StepBlocks
forms:
  subject: the dyadic double step function quotient with a Fréchet–Urysohn extension
---
## Definition

Let $X$ be the [dyadic double step function quotient](../step-dyadic-labels/index.md).
Partition $X$ into countable sets called blocks so that the closure
of each block meets only finitely many blocks, and for every sequence
of paths in $X$ with distinct endpoints on each path, a single block
meets the paths at infinitely many indices.

To make such a partition, consider all pairs of a sequence of these
paths and an index in the sequence. There are at most continuum many
pairs, since $X$ is [second countable](../step-dyadic-labels/second-countable.md)
and [metrizable](../step-dyadic-labels/metrizable.md), and a path is determined by
its values at rational times. Each path has continuum many points by
considering the distance from its starting point. Well-order the pairs
in order type at most the initial ordinal of the continuum. For each
pair in turn choose a previously unused point of the indicated path.

For each sequence of paths retain a convergent subsequence of its
chosen points if one exists, and otherwise retain all its points.
Their range is one block. Its closure adds at most the limit in the
first case and no points in the second, by metrizability.
Make all remaining points singleton blocks.

Adjoin a point $p$ to form $Y$. Keep $X$ open with its original
topology. The open neighbourhoods of $p$ are the complements in $Y$
of closed subsets of $X$ contained in finite unions of blocks.

## Description

The space is [locally connected](locally-connected.md) and
[Fréchet–Urysohn](frechet-urysohn.md). Sequences in $X$ can converge
to $p$, although [no path](aspherical.md) from $X$ can reach $p$.
The extension has [dimension at most one](dim-at-most-one.md)
and [second homology that is not finitely generated](finitely-generated-homology.md).
