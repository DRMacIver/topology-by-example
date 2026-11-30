---
name: Compact subsets of the Arens–Fort space are finite
status: lean
lean: TopologyByExample.ArensFort.finite_of_isCompact
order: 1
---
## Statement

Every compact subset of the [Arens–Fort space](../../arens-fort-space/index.md) $X$ is
finite.

## Proof

First, a set $D \subseteq X$ that meets all but finitely many columns $C_m$ in finite sets
is closed: its complement, if it contains $p$, contains all but finitely many points of
all but finitely many columns, so it is open, and if it does not contain $p$ it is open
anyway. If moreover $p \notin D$ and $D$ lies in a compact set $K$, then $D$ is compact,
being closed in $K$, and every point of $D$ is isolated, so the singletons of $D$ form an
open cover with a finite subcover and $D$ is finite.

Let $K$ be compact. If some column $C_m$ contains infinitely many points of
$K \setminus \{p\}$, then $D = (K \setminus \{p\}) \cap C_m$ meets only the column
$C_m$, so by the first paragraph it is finite, a contradiction. Otherwise every column
meets $K \setminus \{p\}$ in a finite set, so $D = K \setminus \{p\}$ is finite by the
first paragraph, and so is $K = D \cup (K \cap \{p\})$. $\blacksquare$

So the open sets of $X^*$ containing $\infty$ are exactly the sets
$\{\infty\} \cup (X \setminus F)$ with $F$ a finite subset of $X$: a finite subset of $X$ is
compact, and closed since $X$ is [Hausdorff](../../arens-fort-space/t2.md).
