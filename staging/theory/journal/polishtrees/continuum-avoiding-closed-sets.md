---
name: Simultaneous avoidance of countably many closed sets by a continuum
kind: general
concerns: {properties: [completely-metrizable, connected, compact, path-connected]}
status: lean
lean: TopologyByExample.exists_continuum_avoiding
---
## Statement

Let $U$ be open in a [completely metrizable](../properties/completely-metrizable.md)
space $X$ and suppose $a,b$ can be joined by a path in $U$. Let
$(F_n)_{n\ge0}$ be closed subsets of $X$. Suppose that for every $n$
and every open $V\subseteq U$ in which $a,b$ can be joined by a path,
they can also be joined in $V\setminus F_n$.

Then a compact connected subset of $U\setminus\bigcup_n F_n$
contains both $a$ and $b$.

## Proof

Fix a compatible complete metric and put $V_0=U$. Given $V_n$ in
which the points can be joined, take a path between them in
$V_n\setminus F_n$. Cover its compact image by finitely many balls
of radius $1/(n+1)$. By normality take an open neighbourhood $V_{n+1}$
of the image whose closure is contained in both $V_n\setminus F_n$
and the union of the balls.

For each $n$ choose a path image $P_n$ in $V_n$ joining $a,b$. The
union of all these images is totally bounded. Indeed the tail after
$n$ is covered by the finitely many balls for $V_{n+1}$, and the
earlier images form a compact set. Thus the closure of the union is
compact by completeness.

Now put $K_n=\overline{\bigcup_{k\ge n}P_k}$. These are decreasing
compact connected sets, since the paths have a common point.
Their intersection is connected. Indeed, if it split into two nonempty
closed parts, disjoint open neighbourhoods of those parts would cover
some $K_n$ by compactness, separating it. The intersection contains
$a,b$ and lies in $U\setminus F_n$ for each $n$ since
$K_{n+1}\subseteq\overline{V_{n+1}}$. $\blacksquare$
