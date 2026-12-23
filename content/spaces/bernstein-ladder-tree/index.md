---
name: Ladder tree with Bernstein exceptional sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.BernsteinLadderTree.Space
  module: TopologyByExample.Spaces.BernsteinLadderTreeCovers
forms:
  subject: the ladder tree with Bernstein exceptional sets
---
## Definition

*Nodes and codes.* The finite sequences of countable ordinals are called *nodes*. Write $t\alpha$ for the extension of a
node $t$ by the term $\alpha$. Let $\mathcal C=\{0,1\}^{\mathbb N}$ with the product topology. Fix an injection
$r\colon\omega_1\to\mathcal C$ and a set $P_t\subseteq\mathcal C$ for each node $t$ such that

- the sets $P_t$ are pairwise disjoint and disjoint from $r(\omega_1)$, and
- each $P_t$ meets every uncountable closed subset of $\mathcal C$.

These exist. There are at most $\mathfrak c$ nodes and at most $\mathfrak c$ uncountable closed sets
$F\subseteq\mathcal C$, and each such $F$ has $\mathfrak c$ points. So by a recursion of length $\mathfrak c$ we can
choose distinct points $p(F,t)\in F$ and $q(\alpha)\in\mathcal C$, for all such $F$, all nodes $t$ and all
$\alpha<\omega_1$. Let $P_t$ be the set of all $p(F,t)$, and let $r=q$.

*Small sets.* A set $S\subseteq\omega_1$ is *small for* $t$ if $\overline{r(S)}\cap P_t=\varnothing$. Finite sets are
small for every node, and subsets and finite unions of sets small for $t$ are small for $t$. A set $S$ that is small for
some $t$ is countable, since the closed set $\overline{r(S)}$ misses $P_t$ and is therefore countable.

*The space.* For each countable limit ordinal $\delta>0$ choose a strictly increasing sequence
$b_\delta\colon\mathbb N\to\delta$ with supremum $\delta$. The points of $X$ are

- the nodes $t$,
- a point $p_t$ for each node $t$, called the *leaf* at $t$,
- the sequences $b_\delta$, called *branches*, and
- a point $e_\alpha$ for each $\alpha<\omega_1$, called a *shared* point.

For a node $t$ let $[t]$ be the set of all nodes and branches with initial segment $t$, together with the leaves at nodes
with initial segment $t$. A set $U\subseteq X$ is open if for every node $t\in U$ the sets
$$
\{\alpha:[t\alpha]\not\subseteq U\}\quad\text{and}\quad\{\alpha:e_\alpha\notin U\}
$$
are small for $t$. These sets are closed under finite intersections and arbitrary unions.

*First observations.* The leaves, the branches and the shared points are isolated. Points are closed, because for each
point $x$ and node $t$ at most one of the sets $[t\alpha]$ contains $x$. Each set $[t]$ is closed. Indeed, for a node
$s\notin[t]$ at most one of the sets $[s\alpha]$ meets $[t]$. The union of $[t]$ and the set of all shared points is
open.

## Description

The space is [sequential](sequential.md), it has
[unique sequential limits](unique-sequential-limits.md), and compact sets
[are closed](../../theorems/sequential-unique-sequential-limits-implies-kc.md), but it is
[not Hausdorff](t2.md). It is [semiregular](semiregular.md) and [strongly Choquet](strongly-choquet.md).

It is [ω-Rothberger](omega-rothberger.md), and every ω-cover has a
[groupable ω-subcover](omega-choose-groupable.md). The second player nevertheless has
[no winning strategy](strategically-menger.md) in the Menger game. Every $k$-cover has a
[countable $k$-subcover](k-lindelof.md), but the space is [not $k$-Menger](k-menger.md).
