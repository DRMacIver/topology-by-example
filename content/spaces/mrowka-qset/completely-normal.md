---
value: true
status: lean
lean: TopologyByExample.MrowkaDevelop.completely_normal
lean_proof: TopologyByExample.MrowkaDevelop.completely_normal required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
---
Let $A,B\subseteq X$ satisfy $A\cap\overline B=\varnothing$ and
$\overline A\cap B=\varnothing$. We first cover $A$ by countably
many open sets whose individual closures miss $B$.

The nodes of $A$ form one such set. For each tip $q$ in $A$, choose
$k_q$ so that $N(q,k_q)$ misses $B$. Since $Q$ is a
[Q-set](index.md), the tips of $A$ form a relative $F_\sigma$ in
$Q$ with its Cantor topology. Write them as
$Q\cap\bigcup_n F_n$ with $F_n$ closed in Cantor space. Take
$$
U_n=\bigcup_{q\in Q\cap F_n}N(q,k_q).
$$
No node of $B$ lies in $\overline{U_n}$, since nodes are isolated.
If $r$ is a tip in $B$, some initial segment of $r$ of length $m$
has no extension in $F_n$. Hence $N(r,m)$ misses $U_n$, and $r$ is
outside its closure.

Including the open set of nodes of $A$ and reindexing, we have the
desired cover $(G_n)$ of $A$. Similarly obtain $(H_n)$ covering $B$
with each $\overline{H_n}$ disjoint from $A$. The open sets
$$
\bigcup_n\left(G_n\setminus\bigcup_{i\le n}\overline{H_i}\right)
\quad\text{and}\quad
\bigcup_n\left(H_n\setminus\bigcup_{i\le n}\overline{G_i}\right)
$$
still contain $A$ and $B$ respectively. They are disjoint, since
each term excludes all opposing terms of equal or smaller index.
$\blacksquare$
