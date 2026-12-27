---
name: 'Clustering sequences in $k_1$-spaces'
kind: general
concerns:
  properties: [k1-space, totally-countably-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.frequently_compact
---
## Statement

Every sequence with a cluster point in a [$k_1$-space](../properties/k1-space.md)
has a subsequence contained in a compact set.

## Proof

For $K\subseteq X$ write $K^\uparrow$ for the intersection of all open sets
containing $K$. Then $y\in K^\uparrow$ precisely when
$\overline{\{y\}}$ meets $K$. If $K$ is compact so is $K^\uparrow$, since
any finite family of open sets covering $K$ also covers $K^\uparrow$.

Suppose $(x_n)$ clusters at $x$ but visits each compact set only finitely
often. Put
$$
F=\bigcup\{\overline{\{x_n\}}:x\notin\overline{\{x_n\}}\}.
$$
For each compact $K$, only finitely many terms lie in $K^\uparrow$. Thus
$F\cap K$ is a finite union of relatively closed sets in $K$. The
$k_1$ condition makes $F$ closed in $X$. Yet all but finitely many terms
of the sequence belong to $F$, since only finitely many are in
$\{x\}^\uparrow$. Hence $x\in F$, contradicting its definition. $\blacksquare$
