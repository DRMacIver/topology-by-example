---
name: 'Countably many escaping sequences can obstruct k-Menger'
kind: general
concerns:
  properties: [compact, k-menger]
status: lean
lean: TopologyByExample.FiniteRows.not_kMenger
---
## Statement

Suppose $X$ has a family of sequences $x_i\colon\mathbb N\to X$,
indexed by $i\in\mathbb N$, with the following properties.

* Each tail $T_i(n)=\{x_i(m):m\ge n\}$ is closed.
* Each sequence is eventually outside every compact set.
* Whenever $F_i\subseteq\mathbb N$ is finite for each $i$,
  all $x_i[F_i]$ fit in a single compact subset of $X$.

Then $X$ fails to be [k-Menger](../properties/k-menger.md).

## Proof

In round $i$ use $\{X\setminus T_i(n):n\in\mathbb N\}$.
The first two hypotheses make this a k-cover of proper open sets.

For any finite selections choose one representing $n$ for each selected
set in round $i$. Put these indices in $F_i$. The third hypothesis gives
a compact set containing the corresponding $x_i(n)$. Each selected
set misses at least one of these points, so the selections together
fail to form a k-cover. $\blacksquare$
