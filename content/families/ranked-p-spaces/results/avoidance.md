---
name: 'Avoiding a prescribed sparse support'
order: 5
status: lean
lean: TopologyByExample.RankedP.tuple_selection
---
## Statement

Use the admission rule for $\Gamma$.
Let $r$ be a rank bound, possibly $\infty$, and let $T$ be a
family of sequences of admitted labels of ranks below $r$.
There is a set $C$ of at most $\mathfrak c$ labels with the
following property. Suppose a sequence in $T$ avoids $C$.
For every admitted $a$ satisfying
$$
d\in C,\quad r(d)<r \quad\Longrightarrow\quad r(d)<r(a),
$$
some sequence in $T$ has all its entries in $C\setminus S(a)$.

## Proof

Obtain $M$ by [simultaneous approximation](tuples.md). If every
sequence in $T$ meets $M$, take $C=M$. Otherwise fix one avoiding
$M$ and let $b_i$ be its approximating limits. Put
$C=M\cup\{b_i:i\in\mathbb N\}$.

Given $a$ as above, the ranks of the $b_i$ are all below $r$,
hence below $r(a)$. For each $i$ take a sparsity test $K_i$
for $S(a)$ at $b_i$. Approximate the $b_i$ simultaneously on
$H=\bigcup_i K_i$ by entries $u_i\in M\setminus H$ of a
sequence in $T$. If $u_i\in S(a)$, agreement on $K_i$ puts
$u_i$ in $K_i$, a contradiction. $\blacksquare$
