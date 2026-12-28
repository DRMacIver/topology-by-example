---
name: Countably compact nodec spaces with a small diagonal are countable
kind: implication
hypotheses: [countably-compact, small-diagonal, nodec]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_nodec
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[nodec](../properties/nodec.md) space with a
[small diagonal](../properties/small-diagonal.md) is countable.

## Proof

Let $S$ consist of the nonisolated points whose singletons are
closed. Each discrete subset $D$ of $S$ is nowhere dense in $X$.
Otherwise a nonempty open subset of $\overline D$ meets $D$,
and by shrinking it around one point $x$ of $D$ we get an open
set in which $\{x\}$ is dense. Since $\{x\}$ is closed, the
open set equals $\{x\}$, contrary to $x\in S$.

By the nodec property, $D$ is closed. Countable compactness makes
it finite, since an infinite closed discrete set would have no
accumulation point. Thus $S$ has no infinite discrete subspace.
It [inherits a small diagonal](small-diagonal-injections.md), so
[it is countable](small-diagonal-no-infinite-discrete-subspace-countable.md).
The points whose singletons are not closed also form a
[countable set](small-diagonal-support.md). Thus there are only
countably many nonisolated points.

Given an open cover, select one member containing each nonisolated
point. The uncovered points form a closed discrete set and so are
finite. This proves Lindelöfness, and therefore
[compactness](lindelof-countably-compact-implies-compact.md).
An uncountable compact space with a small diagonal has
[uncountably many condensation points](compact-small-diagonal-condensation.md).
All would have to be nonisolated, a contradiction. $\blacksquare$
