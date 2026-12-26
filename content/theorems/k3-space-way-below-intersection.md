---
name: Compact intersections of way-below sequences in $k_3$-spaces
kind: general
concerns:
  properties: [k3-space, core-compact, compact]
status: lean
lean: TopologyByExample.CompactTests.KThree.isCompact_iInter_of_wayBelow
---
## Statement

In a [$k_3$-space](../properties/k3-space.md) let
$E_0\supseteq E_1\supseteq\cdots$ be a sequence of sets such that
every open cover of $E_n$ has a finite subfamily covering $E_{n+1}$.
Then $\bigcap_n E_n$ is compact.

## Proof

*Sequences of limits.* First suppose a sequence $(x_n)$ converges to
each point of its range $R$. Every Hausdorff subspace $H$ meets $R$
in a finite set. Indeed, if $H$ contains two distinct terms, take
disjoint relative open neighbourhoods of them in $H$. The corresponding
ambient open sets both contain a tail of the sequence, so this tail
misses $H$.

Every subset of $R$ therefore has closed trace on every compact
Hausdorff subspace. By the $k_3$ property it is closed. For each $x_i$,
the complement of $R\setminus\{x_i\}$ is an open neighbourhood of
$x_i$, so the sequence is eventually equal to $x_i$. It follows that
the sequence is constant.

*Open supersets of the intersection.* Let $U$ be open and contain
$K=\bigcap_n E_n$. We claim that $U$ contains some $E_n$. Otherwise
every $D_n=E_n\setminus U$ is nonempty. Take a maximal family
$\mathcal I$ of open sets containing the empty set, closed under finite
unions, with no member containing any $D_n$. Such a family exists by
Zorn's lemma, since $\{\varnothing\}$ qualifies and the union of a
nonempty chain qualifies.

For each $n$ choose $x_n\in D_n\setminus\bigcup\mathcal I$. If this
were impossible, $\mathcal I\cup\{U\}$ would cover $E_n$. Finitely
many members would cover $E_{n+1}$, and the union of those from
$\mathcal I$ would contain $D_{n+1}$.

Each open neighbourhood $V$ of any $x_i$ lies outside $\mathcal I$.
Adjoining $V$ and taking finite unions must therefore produce a set
containing some $D_n$. Thus $D_n\subseteq W\cup V$ for some
$W\in\mathcal I$. For $m\ge n$ we have $x_m\in D_n$ and $x_m\notin W$,
so $x_m\in V$. This sequence converges to each of its terms and is
therefore constant. Its value belongs to $K\setminus U$, a contradiction.

Now the union of any open cover of $K$ contains some $E_n$. Finitely
many members cover $E_{n+1}$, hence also $K$. $\blacksquare$
