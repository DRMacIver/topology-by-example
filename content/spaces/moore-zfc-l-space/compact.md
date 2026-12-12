---
value: false
status: lean
lean: TopologyByExample.BasicSeparation.mooreZfcLSpace_not_compact
---
Suppose the space is compact. For every $\alpha$ the set of values
$p_\beta(\alpha)$ is then closed in the circle. It omits $-z_\alpha$,
since $z_\alpha$ has infinite order and only nonnegative multiples
occur. Choose an open neighbourhood $U_\alpha$ of $-z_\alpha$
disjoint from this set.

By the uniform Kronecker theorem there is a natural number $N_\alpha$
such that for every starting point $u$ of the circle, some
$u+mz_\alpha$ with $0\le m\le N_\alpha$ belongs to $U_\alpha$.
The bound has a common value $N$ on an unbounded set $A\subseteq\omega_1$,
since countably many bounded sets have bounded union.

Apply Moore's oscillation theorem to the singletons from $A$ and
all ordinals below $\omega_1$. It gives $\alpha\in A$ and
$\beta_0,\dots,\beta_N>\alpha$ with
$$
\operatorname{osc}(\alpha,\beta_m)=
\operatorname{osc}(\alpha,\beta_0)+m.
$$
Thus $p_{\beta_m}(\alpha)=p_{\beta_0}(\alpha)+mz_\alpha$.
One of these values must belong to $U_\alpha$, a contradiction. $\blacksquare$
