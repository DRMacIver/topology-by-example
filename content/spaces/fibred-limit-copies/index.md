---
name: Copies of a compact space with fibres over the interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.limit, .pt .infty 0, nofun⟩⟩"}
lean:
  type: TopologyByExample.FibredLimitCopies.Space
  module: TopologyByExample.Spaces.FibredLimitCopies
forms:
  subject: the space of copies of a compact space with fibres over the interval
---
## Definition

*The compact space.* Let $J=[0,1]$. For each $y\in J$ let $L_y=\{\ell_{y,a}:a\in\mathbb R\}$ be an uncountable set and
$t_y$ a further point. The *fibre* over $y$ is $F_y=\{y,t_y\}\cup L_y$. Let $S=\{\infty\}\cup\bigcup_{y\in J}F_y$, where
the fibres are pairwise disjoint and do not contain $\infty$. A set $W\subseteq S$ is open if the following hold.

- If $y\in W\cap J$, then $L_y\setminus W$ is countable, and there are a Euclidean open neighbourhood $V$ of $y$ in $J$ and
  a countable $C\subseteq J$ with $F_z\subseteq W$ for all $z\in V\setminus C$.
- If $t_y\in W$, then $L_y\setminus W$ is finite.
- If $\infty\in W$, then $F_y\subseteq W$ for all but finitely many $y\in J$.

These sets are closed under finite intersections and arbitrary unions. The points $\ell_{y,a}$ are isolated, and all
points are closed. A set $V\subseteq J$ is open in the subspace topology of $J$ if and only if each $y\in V$ has a
Euclidean neighbourhood $N$ with $N\setminus V$ countable. Indeed, for such a set $V$ the set $\bigcup_{y\in V}F_y$ is open
in $S$.

*Compact subsets.* A set $A\subseteq S$ is compact if and only if

1. $t_y\in A$ for every $y$ for which $L_y\cap A$ is infinite, and
2. if $A$ meets infinitely many fibres, then $\infty\in A$.

Suppose first that both conditions hold. If $A$ meets only one fibre and $\infty\notin A$, then $A$ is finite, or
$t_y\in A$ and every neighbourhood of $t_y$ contains all but finitely many points of $A$. So $A$ is compact. Hence $A$ is
compact if it meets only finitely many fibres and $\infty\notin A$. If $\infty\in A$ and $W$ is an open set containing
$\infty$, then $A\setminus W$ satisfies condition 1 and meets only finitely many fibres. So $A\setminus W$ is compact.
Hence $A$ is compact.

Conversely, let $L_y\cap A$ be infinite and $t_y\notin A$, and let $D\subseteq L_y\cap A$ be countably infinite. For every
$D'\subseteq D$ the set $D'\cup\{t_y\}$ is closed in $S$. So the sets $S\setminus((D\setminus\{d\})\cup\{t_y\})$ with
$d\in D$ form an open cover of $A$, and each of them contains only one point of $D$. Hence $A$ is not compact. If $A$
meets infinitely many fibres and $\infty\notin A$, let $D\subseteq A$ be a countably infinite set with at most one point in
each fibre. For every $D'\subseteq D$ the set $D'\cup\{\infty\}$ is closed in $S$, and the same argument applies.

In particular $S$ is compact.

*The space.* Let $X=(S\times\mathbb N)\cup\{p\}$. A set $U\subseteq X$ is open if

- for each $n$ the set $U_n=\{x\in S:(x,n)\in U\}$ is open in $S$, and
- in case $p\in U$, for each $y\in J$ there are a neighbourhood $N$ of $y$ in $S$ and an $m\in\mathbb N$ such that
  $N\subseteq U_n$ for all $n\ge m$.

Each copy $S\times\{n\}$ is open and closed in $X$ and homeomorphic to $S$. For each $y\in J$ the points $(y,n)$ converge
to $p$.

*Neighbourhoods that avoid countable sets.* Let $y\in J$, and let $D\subseteq S$ be countable with $y\notin D$. The set
consisting of $y$, of $L_y\setminus D$ and of all fibres $F_z$ with $z\ne y$ and $F_z\cap D=\varnothing$ is a
neighbourhood of $y$ in $S$ that misses $D$. So the theorems on
[compact sets](../../theorems/copies-with-limit-compact-sets.md) and on
[covers](../../theorems/copies-with-limit-compact-covers.md) for copies with a limit point apply to $X$ and the inclusion
of $J$ into $S$.

## Description

The space is [σ-compact](sigma-compact.md), [Rothberger](rothberger.md) and
[strategically $k$-Menger](strategically-k-menger.md), but it is [not $k$-Rothberger](k-rothberger.md).

It is [strongly Choquet](strongly-choquet.md), [well-filtered](well-filtered.md), [coherent](coherent.md) and
[semiregular](semiregular.md). It has [compact subsets that are not closed](kc-space.md) and
[nonclosed retracts](closed-retracts.md). It is [not a $k_1$-space](k1-space.md).
