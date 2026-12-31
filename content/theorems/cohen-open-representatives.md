---
name: Representatives for countably many open sets in a Rothberger space
kind: general
concerns:
  properties: [rothberger]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.CoverGames.exists_open_representatives
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Let $X$ be a nonempty [Rothberger](../properties/rothberger.md)
space with the following boundedness property. For every sequence
of countable open covers there are finite selections from the covers
such that each point belongs to the union of the selection in all
sufficiently late rounds.

Given open sets $U_j$ for $j\in\mathbb N$, there is a set $P\subseteq X$
of size at most $\aleph_1$ such that, for every $x\in X$, some $p\in P$
satisfies
$$
\forall j\in\mathbb N\quad p\in U_j\ \Longrightarrow\ x\in U_j.
$$

## Proof

Write $B(x)=\{j:x\in U_j\}$. Since $\mathfrak c=\aleph_2$, choose
$(q_\xi)_{\xi<\omega_2}$ so that every set $B(x)$ occurs among the
$B(q_\xi)$. If no such $P$ exists, for each $\xi$ choose $x_\xi$ such
that $B(q_\eta)\nsubseteq B(x_\xi)$ for every $\eta<\xi$. Thus for
each $x$, all sufficiently late $x_\xi$ miss some $U_j$ containing $x$.

Code finite subsets of $\mathbb N$ injectively by integers, writing
$c(F)$ for the code of $F$. Apply the trace hypothesis to
$$
A_\xi=\{c(F):F\subseteq\mathbb N\text{ finite},\
                     x_\xi\notin\bigcup_{j\in F}U_j\}.
$$
Let $\mathcal L$ be the resulting countable family. It is nonempty,
since otherwise the sequence of empty sets would violate the second
condition on $\mathcal L$.

Fix $E\in\mathcal L$. Call $F$ admissible if cofinally many $\xi$
satisfy both $A_\xi\subseteq E$ and $c(F)\in A_\xi$. The empty set
is admissible. From any admissible $F$ offer all $U_j$ such that
$F\cup\{j\}$ remains admissible. This covers $X$. Indeed, for each
$x$, cofinally many indices witnessing admissibility of $F$ miss
some $U_j$ containing $x$. As there are only countably many $j$
and $\omega_2$ is regular, a single $j$ works cofinally often.

Use [adaptive Rothberger selection](adaptive-open-cover-selection.md),
starting with the empty set and adjoining the chosen index after
each turn. This gives a cover of $X$ for which the code of the indices
in each finite initial segment belongs to $E$.

Repeat these covers in a sequence with each $E$ occurring infinitely
often. By boundedness choose finite initial segments, with index sets
$F_m$, whose unions cover each point in all sufficiently late rounds.
For every $k$ the set $W_k=\{c(F_m):m\ge k\}$ meets every member of
$\mathcal L$. Thus some $A_\xi$ meets all $W_k$. This says that
$x_\xi$ misses the chosen unions at arbitrarily late rounds, a
contradiction. $\blacksquare$
