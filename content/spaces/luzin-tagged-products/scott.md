---
value: true
status: lean
lean: TopologyByExample.QuasiTwins.scott
lean_proof: TopologyByExample.QuasiTwins.scott (TopologyByExample.QuasiTwins.sites_thin required_pos_exists_2d_luzin_2d_set)
---
Every open set is Scott open by the
[$d$-space property](d-space.md). Conversely, let $U$ be Scott open.
If $U$ is not open, [first countability](first-countable.md) gives
a sequence outside $U$ converging to $x\in U$. We construct an
increasing sequence outside $U$ whose supremum is above $x$.

*Choosing a subsequence.* Take $r_n$ strictly decreasing to $t_x$
with $t_x<r_n<1$. The [size bounds](index.md) satisfy
$$
(i+2)c_i(r_{n+1})\le c_i(r_n)\qquad(i\ge m_n)
$$
for a suitable $m_n$, since $(i+1)(r_n-r_{n+1})>1$ eventually.
Pass to a subsequence whose tags all have the same colour, assigning
a colour arbitrarily when there are no tags. Thin it further to a
sequence $u_j$ satisfying
$$
t_{u_j}<r_{j+1},\qquad T_i(u_j)\subseteq T_i(x)
\quad\text{if }i<j\text{ or }i<m_n\text{ for some }n\le j .
$$
Only finitely many neighbourhood tests are required at each step.

*Taking unions of tails.* Form $w_n$ with parameter $r_n$ and
$$
T_i(w_n)=T_i(x)\cup\bigcup_{j\ge n}T_i(u_j),\qquad
R(w_n)=\bigcup_{j\ge n}R(u_j).
$$
The tags fit and are of one colour. For $i<m_n$ there are no new
letters. For $i\ge m_n$ only the terms $n\le j\le i$ can add letters,
so the union uses at most $i+2$ sets, including $T_i(x)$, each of
size at most $c_i(r_{n+1})$. Thus $w_n$ satisfies the size bounds.

By the [order description](results/order.md), $w_n$ increases and
$w_n\le u_n$, so $w_n\notin U$. Its supremum $z$ has parameter at
most $t_x$ and $T_i(z)\subseteq T_i(x)$ for each $i$, since the
coordinate unions eventually equal $T_i(x)$. Every tag absent from
$x$ is eventually absent from $u_j$ by convergence, hence absent from
$z$. Thus $x\le z$ and $z\in U$, contrary to Scott openness. $\blacksquare$
