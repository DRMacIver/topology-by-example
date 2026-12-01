---
name: Nonempty clopen sets are unbounded
status: lean
lean: TopologyByExample.CompleteErdosSpace.exists_norm_gt_of_isClopen
---
## Statement

For every nonempty clopen subset $U\subseteq E_d$ and every $R\in\mathbb R$,
there is $x\in U$ with $\lVert x\rVert>R$.

## Proof

*Clopen neighbourhoods of zero.* Suppose $0\in U$ and $\lVert x\rVert\le R$
for every $x\in U$. Starting with $u_0=0$, choose at stage $n$ the largest
allowed positive dyadic value $q_n=2^{-m_n}$ for which
$$u_{n+1}=u_n+q_ne_n\in U.$$
Here $e_n$ is the $n$th unit coordinate vector. The $n$th coordinate of $u_n$
is zero, and the points $u_n+2^{-m}e_n$ converge to $u_n$, so openness
ensures such a choice exists. The largest value corresponds to the least
possible exponent.

The norms of the partial sums $u_n=\sum_{k<n}q_ke_k$ are bounded by $R$,
so $\sum_k q_k^2<\infty$. Consequently $u_n$ converges in $E_d$ to
$x=(q_k)_k$, and $q_n\to0$. Eventually $q_n<1$, so $2q_n$ is still an
allowed coordinate. Maximality of $q_n$ then gives
$$v_n=u_n+2q_ne_n\notin U.$$
But $v_n=u_{n+1}+q_ne_n\to x$. Closedness of $U$ gives $x\in U$;
closedness of its complement gives $x\notin U$, a contradiction.

*Arbitrary nonempty clopen sets.* Choose $a\in U$. Its truncations
$a^{[N]}=(a_0,\ldots,a_{N-1},0,0,\ldots)$ converge to $a$, so some
$a^{[N]}\in U$. Let $T(y)$ replace the first $N$ coordinates of $y\in E_d$
by those of $a$. This is a continuous map $E_d\to E_d$, and $T(0)=a^{[N]}$.
Hence $V=T^{-1}[U]$ is a clopen neighbourhood of zero.

If $U$ were bounded by $R$, then $V$ would be bounded too. Indeed,
$$y=T(y)-a^{[N]}+y^{[N]},\qquad
\lVert y\rVert\le R+\lVert a^{[N]}\rVert+N\quad(y\in V),$$
because each coordinate of $y$ has absolute value at most one and
$\lVert y^{[N]}\rVert\le N$. This contradicts the first part.
$\blacksquare$
