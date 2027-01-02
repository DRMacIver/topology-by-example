---
name: 'Countable traces turn simultaneous intersections into a union of tails'
kind: general
status: lean
lean: TopologyByExample.Alpha.Cohen.capture
concerns:
  properties: [alpha-1, alpha-1-5]
---
## Statement

Assume the first two clauses of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Give $\mathbb N$ any topology, fix $x$ and take sets $S_n\subseteq\mathbb N$.
A set $A$ *converges* to $x$ if $A\setminus U$ is finite for every
neighbourhood $U$ of $x$. This includes every finite set.
Assume that for every family of at most $\aleph_1$ subsets of
$\mathbb N$ there is an $A$ converging to $x$ meeting each infinite
member of the family contained in some $S_n$ infinitely often.

Then some $B$ converging to $x$ almost contains each $S_n$.

## Proof

List all subsets of $\mathbb N$ as $(F_\eta)_{\eta<\omega_2}$,
using $\mathfrak c=\aleph_2$. For $\xi<\omega_2$ use the assumption
on $\{F_\eta:\eta<\xi\}$ to choose $A_\xi$. This family of tests
has size at most $\aleph_1$.

Apply the first clause to $(A_\xi)$. List the traces as $(E_i)$
with repetitions as needed. They cannot form the empty family,
by considering empty test sets. Each $E_i$ almost contains each
$S_n$. Otherwise $S_n\setminus E_i$ occurs as some $F_\eta$.
Take $\xi>\eta$ with $A_\xi\subseteq E_i$. The requirement on
$A_\xi$ contradicts its disjointness from that test.

Set
$$
 B=\bigcup_n\left(S_n\cap\bigcap_{i\le n}E_i\right).
$$
For each $n$, the set $S_n\setminus B$ is finite. For each $i$
only the first $i$ terms can contribute to $B\setminus E_i$,
and each contributes finitely.

If $B\setminus U$ were infinite for some neighbourhood $U$ of $x$,
all its tails would meet every $E_i$. The trace property would
give a single $A_\xi$ meeting all those tails, contradicting the
convergence of $A_\xi$. $\blacksquare$
