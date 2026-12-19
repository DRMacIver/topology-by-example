---
name: Approximating a linearly ordered net limit from a countable subset
kind: general
concerns:
  properties: [sigma-locally-finite-network, countable-tightness, radial, pseudoradial]
status: lean
lean: TopologyByExample.NetworkRadial.countable_subset_of_limit
---
## Statement

Suppose $X$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Let $(x_i)_{i\in I}$ be a net indexed by a nonempty linearly ordered set,
converging to $x$. Then some countable subset of its range has $x$ in its closure.

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. For each $n$ choose a neighbourhood of $x$ meeting only
finitely many members of $\mathcal N_n$, and an index $i_n$ such that
all $x_j$ with $j\ge i_n$ lie in that neighbourhood. Select $x_{i_n}$
and one term of this tail from each member of $\mathcal N_n$ that the
tail meets. Together the selected terms form a countable set $D$.

Let $U$ be an open neighbourhood of $x$. Choose $k$ so that $x_j\in U$
for $j\ge k$. If some $i_n\ge k$, then $x_{i_n}\in D\cap U$. Otherwise
$k>i_n$ for every $n$. Choose a network member $N\in\mathcal N_n$ with
$x_k\in N\subseteq U$. Since $x_k$ belongs to the tail starting at $i_n$,
we selected a term in $N$. Thus $D$ meets $U$ in either case. $\blacksquare$
