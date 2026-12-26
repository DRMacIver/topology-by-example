---
name: Disjoint open sets without a clopen separator
status: lean
lean: TopologyByExample.StoneCechRemainder.exists_clopen_gap
---
## Statement

Each nonempty clopen subset of $\mathbb N^*$ contains disjoint open sets
$U,V$ such that every clopen set containing $U$ meets $V$.

## Proof

Write the [given clopen set](clopen-subsets.md) as $B^*$, where
$B\subseteq\mathbb N$ is infinite. Partition $B$ into infinitely many
infinite rows $B_n$, indexed by $\mathbb N$. Put
$$
U=\bigcup_n B_n^*,\qquad
V=\bigcup\{S^*:S\subseteq B,\ S\cap B_n\text{ is finite for every }n\}.
$$
These are open subsets of $B^*$. They are disjoint since no free
ultrafilter contains two sets with finite intersection.

If $C^*$ contains $U$, then $B_n\setminus C$ is
[finite](clopen-inclusion.md) for every $n$. Choose one element
of $C$ in each row. The set $S$ of these elements is infinite, so
$S^*$ is nonempty. It lies in $C^*\cap V$, as required. $\blacksquare$
