---
name: 'Tails of all rows from a countable $cs^*$-network'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.of_network
---
## Statement

Let $x\in X$ and $D\subseteq X$. A *$cs^*$-network at $x$ on $D$*
is a family $\mathcal L$ of subsets of $X$ such that for every open
neighbourhood $U$ of $x$ and every infinite $S\subseteq D$ converging
to $x$, some $L\in\mathcal L$ lies in $U$ and meets $S$ infinitely.

Suppose such a network is countable. Let $(S_i)$ be disjoint countably
infinite subsets of $D$ converging to $x$. If every
[thinning](../properties/full-transversal-dichotomy.md) has a full
transversal converging to $x$, then a single set converging to $x$
contains all but finitely many points of every $S_i$.

## Proof

*Finite unions.* Fix an open neighbourhood $U$ of $x$. List the
members of $\mathcal L$ contained in $U$, allowing repetitions and
adding the empty set. Let $V_j$ be the union through step $j$.
Suppose that each $X\setminus V_j$ meets infinitely many rows in
infinite sets. The [simultaneous selection lemma](transversal-simultaneous.md)
gives a set converging to $x$ and meeting each $X\setminus V_j$
infinitely often. From this set take distinct $a_j\notin V_j$.
The set of $a_j$ still converges to $x$. Each listed member meets it
only finitely often, contrary to the network property.

*One choice of tails.* Consider every finite union $V$ of network
members for which $S_i\setminus V$ is infinite for only finitely
many $i$. These unions form a countable family and each open
neighbourhood $U$ of $x$ contains at least one of them. List the
unions with repetitions if necessary. Apply the
[trimming lemma](transversal-trimming.md) to their complements. For
$B=X\setminus U$ we have $B\subseteq X\setminus V$ for one such $V$,
and $B$ meets each $S_i$ finitely by convergence. The set supplied by
that lemma therefore misses $U$ in only finitely many points. $\blacksquare$

For countable $D$, existence of a countable network as above is
equivalent to [countably separating the converging sets from the
sets missing a neighbourhood](transversal-separated-pair.md).
