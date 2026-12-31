---
name: A bound on families with disjoint closures on countable subsets
kind: general
concerns:
  properties: [normal, countable-tightness]
status: lean
lean: TopologyByExample.ExtremalTree.no_countably_separated_powerset
---
## Statement

Let $X$ be a [normal](../properties/normal.md) space of
[countable tightness](../properties/countable-tightness.md), and let
$(x_i)_{i\in I}$ be a family of points of $X$. There is no family
$(p_s)_{s\subseteq I}$ in the closure of $\{x_i:i\in I\}$ such that
$p[A]$ and $p[B]$ have disjoint closures for all disjoint countable
families $A,B\subseteq\mathcal P(I)$.

## Proof

Suppose there were such a family. The disjointness of closures would
hold for arbitrary disjoint $A$ and $B$. Indeed, a point in both closures
would already belong to the closures of countable subsets of the two
images by countable tightness. Choosing one index for each point of
these subsets would contradict the hypothesis.

Write $x[s]=\{x_i:i\in s\}$ and put
$$
S=\{s\subseteq I:p_s\notin\overline{x[s]}\}.
$$
The closures of $p[S]$ and $p[\mathcal P(I)\setminus S]$ are disjoint,
so normality gives disjoint open neighbourhoods $U,V$ of them.

Take $s=\{i\in I:x_i\in U\}$. If $s\in S$, then $p_s\in U$, so every
neighbourhood of $p_s$ meets the original family inside $U$. This puts
$p_s$ in $\overline{x[s]}$. If $s\notin S$, then $p_s\in V$, ruling
out membership in $\overline{x[s]}$. Both cases contradict the definition
of $S$. $\blacksquare$
