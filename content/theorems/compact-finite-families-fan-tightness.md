---
name: Compact-finite families and countable fan tightness
kind: general
concerns:
  properties: [k1-space, countable-fan-tightness, countable-tightness, weakly-locally-compact]
status: lean
lean: TopologyByExample.FanTightness.locallyFinite_of_compact_finite
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If each compact set meets only finitely many members of a family
$(A_i)_{i\in I}$, then the family is locally finite.

## Proof

Write $\uparrow K$ for the intersection of the open sets containing
$K$. Every open cover of $K$ covers $\uparrow K$ by its union, so
$\uparrow K$ is compact whenever $K$ is compact.

Suppose every neighbourhood of $x$ meets infinitely many members of
the family. After omitting finitely many indices the union still has
$x$ in its closure. By countable tightness, which follows from
countable fan tightness by taking a constant sequence of sets, we may
choose a countable set of points of this union with $x$ in its
closure. Label each point by an index of a set containing it.

Construct a sequence of such sets $S_n$, each enumerated with
repetitions allowed. Always omit the indices meeting $\uparrow\{x\}$.
At stage $n$, also omit the labels of the first $n$ terms of each
earlier enumeration. Each label then occurs at only finitely many
stages. It follows that each compact set meets only finitely many
$S_n$, since it meets only finitely many $A_i$.

Choose finite $B_n\subseteq S_n$ so that $x\in\overline{\bigcup_n B_n}$.
Put $D_n=\bigcup_{y\in B_n}\overline{\{y\}}$. Each $D_n$ is closed and
misses $x$ by the omission of labels meeting $\uparrow\{x\}$.
If $D_n$ meets a compact $K$, then $B_n$ meets $\uparrow K$. Thus only
finitely many $D_n$ meet $K$. The union of the $D_n$ is therefore
closed on every compact set, hence closed in $X$. This contradicts
the choice of the $B_n$. $\blacksquare$
