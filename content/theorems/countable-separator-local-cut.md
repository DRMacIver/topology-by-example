---
name: A countable separator contains a local cut point
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.local_cut_of_countable_separator
concerns:
  properties: [locally-connected, completely-metrizable, has-isolated-point]
---
## Statement

Let $X$ be a locally connected completely metrizable space without
isolated points. Suppose $U$ is a connected open subset and $D$ is a
countable subset of $X$. If $U\setminus D$ is disconnected, some
$x\in D$ has a connected open neighbourhood $V\subseteq U$ such that
$V\setminus\{x\}$ is disconnected. Thus $x$ is a
[local cut point](homogeneous-local-cut-charts.md).

## Proof

Let $P,Q$ be the two sides of a separation of $U\setminus D$.
Since the singletons are nowhere dense, Baire category makes
$U\setminus D$ dense in $U$. Hence $\overline P$ and $\overline Q$
cover $U$. By connectedness they meet in $U$, and since $P$ and $Q$
are relatively closed in $U\setminus D$,
$$
\varnothing\ne B=U\cap\overline P\cap\overline Q\subseteq D.
$$

The set $B$ is closed in $U$, hence a $G_\delta$ in $X$ and
[completely metrizable](g-delta-completely-metrizable.md).
As a nonempty countable Baire space it has an
[isolated point](countable-t1-second-category-implies-isolated-point.md) $x$.
Choose a connected open neighbourhood $V$ of $x$ inside $U$ that
misses $B\setminus\{x\}$. Every neighbourhood of $x$ meets both
$P$ and $Q$. Neither contains $x$, so $\overline P$ and $\overline Q$
separate $V\setminus\{x\}$. $\blacksquare$
