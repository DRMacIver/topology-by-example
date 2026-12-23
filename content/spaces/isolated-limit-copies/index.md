---
name: Copies of a compact space with uncountably many isolated points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.limit, .pt .infty 0, nofun⟩⟩"}
lean:
  type: TopologyByExample.IsolatedLimitCopies.Space
  module: TopologyByExample.Spaces.IsolatedLimitCopies
forms:
  subject: the space of copies of a compact space with uncountably many isolated points
---
## Definition

*The space $Z$.* Let $J$ be the set $[0,1]$ with the topology whose open sets are the sets $V$ such that every
$x\in V$ has a Euclidean neighbourhood $N$ with $N\setminus V$ countable. Let $T$ be the
[ladder tree with countable exceptional sets](../countable-ladder-tree/index.md). Let $Z=J\sqcup T$ be the disjoint
sum. Every countable subset of $Z$ is closed. For $J$ this follows from the definition. For $T$ it holds because $T$
is a [P-space](../countable-ladder-tree/p-space.md) whose points are closed.

*The compact space.* Let $S=Z\cup E\cup\{\infty\}$, where $E=\{e_a:a\in\mathbb R\}$ is an uncountable set of further
points. A set $U\subseteq S$ is open if the following hold.

- The set $U\cap Z$ is open in $Z$.
- If $U$ meets $Z$, then $E\setminus U$ is countable.
- If $\infty\in U$, then $S\setminus U$ is finite.

These sets are closed under finite intersections and arbitrary unions. The points of $E$ are isolated, and all points
of $S$ are closed. The topology of $Z$ is the subspace topology, since $V\cup E$ is open in $S$ for every open
$V\subseteq Z$. Every subset of $S$ that contains $\infty$ is compact, because an open set containing $\infty$
contains all but finitely many points. In particular $S$ is compact.

*The space.* Let $X=(S\times\mathbb N)\cup\{p\}$. A set $U\subseteq X$ is open if

- for each $n$ the set $U_n=\{x\in S:(x,n)\in U\}$ is open in $S$, and
- in case $p\in U$, for each $z\in Z$ there are a neighbourhood $N$ of $z$ in $S$ and an $m\in\mathbb N$ such that
  $N\subseteq U_n$ for all $n\ge m$.

Each copy $S\times\{n\}$ is open and closed in $X$ and homeomorphic to $S$. For each $z\in Z$ the points $(z,n)$
converge to $p$. The points of $X$ are closed.

If $z\in Z$ and $D\subseteq S$ is countable with $z\notin D$, then $S\setminus(D\cup\{\infty\})$ is a neighbourhood of
$z$ that misses $D$. So the theorems on [compact sets](../../theorems/copies-with-limit-compact-sets.md) and on
[covers](../../theorems/copies-with-limit-compact-covers.md) for copies with a limit point apply to $X$.

## Description

The space is [σ-compact](sigma-compact.md) and [$k$-Menger](k-menger.md). It is [Rothberger](rothberger.md) but
[not $k$-Rothberger](k-rothberger.md), and the second player has [no winning strategy](strategically-k-menger.md) in the
$k$-Menger game.

It is [strongly Choquet](strongly-choquet.md), [well-filtered](well-filtered.md) and [coherent](coherent.md). It has
[compact subsets that are not closed](kc-space.md) and [nonclosed retracts](closed-retracts.md), and it is
[not semiregular](semiregular.md).
