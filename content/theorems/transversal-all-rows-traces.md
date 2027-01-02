---
name: 'Removing overlaps when some rows may be finite'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.capture_traces
---
## Statement

Fix $x\in X$. Write $A\to x$ if each neighbourhood of $x$ misses
only finitely many points of $A$. Suppose the following implication
holds for every sequence of pairwise disjoint countably infinite
sets $R_n\to x$. If for every
choice of infinite $T_n\subseteq R_n$ there is a set $B\to x$
meeting every $T_n$, then some $A\to x$ contains all but finitely
many points of every $R_n$.

Let $(S_n)_{n\in\mathbb N}$ be countable sets converging to $x$,
possibly finite and possibly overlapping. Suppose that for every
infinite $J\subseteq\mathbb N$ and every choice of infinite
$T_n\subseteq S_n$ for $n\in J$, some $B\to x$ meets every one of
these $T_n$.

Then there is a set $A\to x$ such that $S_n\setminus A$ is finite
for every $n$.

## Proof

Keep each point only at its first occurrence. Put
$$
 R_n=S_n\setminus\bigcup_{j<n}S_j,
 \qquad I=\{n\mid R_n\text{ is infinite}\}.
$$
The $R_n$ are pairwise disjoint and still converge to $x$.

*Infinitely many infinite remainders.* List the rows $R_n$ with
$n\in I$ in increasing order of their indices. Any choice of infinite
subsets of these rows is also a choice for the $S_n$ with $n\in I$.
The hypothesis for $J=I$ supplies a converging set meeting them all.
The disjoint case therefore gives $A\to x$ with $R_n\setminus A$
finite for $n\in I$.

*Finitely many infinite remainders.* Take $A=\bigcup_{n\in I}R_n$.
This finite union converges to $x$, including when $I$ is empty.

In either case $R_n\setminus A$ is finite for every $n$, since
$R_n$ itself is finite for $n\notin I$. Each point of $S_n$ first
appears at an index at most $n$, so
$$
 S_n\setminus A\subseteq\bigcup_{j\le n}(R_j\setminus A).
$$
The right side is finite. $\blacksquare$

Testing each infinite set of indices is useful when
[projecting rows under a map](transversal-all-rows-inducing.md).
Even a single finite image would prevent a choice of infinite
subsets at all indices at once.
