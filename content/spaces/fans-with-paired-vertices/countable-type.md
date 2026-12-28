---
value: false
status: lean
lean: TopologyByExample.PairedFans.not_countableType
---
The sequence $a_n$ converges to $p$, so
$K=\{p\}\cup\{a_n:n\in\mathbb N\}$ is compact.
Every compact superset $L$ of $K$ misses some $b_n$. Indeed, the
open sets obtained by deleting all $b_m$ with $m\ge k$ form an
increasing cover of the whole space.

Fix such an $n$ and suppose $L$ has a countable outer base
$U_i$, taken decreasing by forming successive finite intersections.
Since $a_n\in L$, choose $c_{n,i,j_i}\in U_i$ for each $i$.

For $k\in\mathbb N$ delete from the whole space $b_n$ and
the leaves $c_{n,i,j_i}$ for $i\ge k$. The remaining set $V_k$
is open. In particular $a_n$ has lost at most one leaf per row.
The sets $V_k$ increase and cover $L$, so some $V_k$ contains
$L$. It must then contain $U_i$ for some $i\ge k$, contradicting
$c_{n,i,j_i}\in U_i\setminus V_k$. $\blacksquare$
