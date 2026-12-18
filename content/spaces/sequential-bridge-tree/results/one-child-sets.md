---
name: Sets with at most one child of each vertex
order: 2
status: lean
lean: TopologyByExample.SequentialBridgeTree.oneChild_closed_discrete
---
## Statement

Let $C$ be a set of vertices containing at most one child of each vertex.
Then every subset of $C$ is closed, and $C$ is a discrete subspace.

## Proof

Let $S\subseteq C$. We show that $X\setminus S$ is open. Let $w$ be a vertex
and let $x_n\in B$ converge in $P$ to $x\in Y$, with $r_w(x)\notin S$. Suppose
that $r_w(x_n)\in S$ for infinitely many $n$. These vertices are children of $w$
lying in $C$, so they are all the same vertex. Since $r_w$ is injective on $B$, the
points $x_n$ for these $n$ are all equal to a single point $t\in B$. Along this
subsequence the constant sequence $t$ converges to $x$, so $x=t$ because $P$ is
Hausdorff. Then $r_w(x)=r_w(t)\in S$, a contradiction. Hence $r_w(x_n)\notin S$
for all large $n$, and $X\setminus S$ is open.

For $c\in C$ the set $C\setminus\{c\}$ is a subset of $C$, hence closed, so
$\{c\}=C\cap\bigl(X\setminus(C\setminus\{c\})\bigr)$ is open in $C$. Thus $C$ is
discrete. $\blacksquare$
