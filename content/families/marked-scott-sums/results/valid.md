---
name: Certificates for isolation
status: lean
lean: TopologyByExample.MarkedScottSum.Valid.isolates
order: 9
---
## Statement

Fix a depth $n$ and write $f_i=f_{n,i}$ for the [leaf maps](leaves.md).
A *parameter* is a pair $p=(x,d)\in C\times C^{\mathbb N}$. It is
*valid* if every $d_i$ is unmarked and, whenever $a=f_i(x)$ is
marked,
$$
d_i\notin[a]_k\quad\Longrightarrow\quad L_n(x)\cap[a]_k\subseteq\{a\}.
$$
Every valid parameter gives an allowed support $L_n(x)$.

## Proof

If $a\in A\cap L_n(x)$, take $i$ with $a=f_i(x)$. Since $d_i\ne a$,
some cylinder $[a]_k$ misses $d_i$ and hence isolates $a$.
If $a\in A\setminus L_n(x)$, some cylinder about $a$ misses the
[closed support](closed-graph.md) altogether. $\blacksquare$
