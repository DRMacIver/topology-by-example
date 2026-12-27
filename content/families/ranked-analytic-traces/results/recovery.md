---
name: 'Recovering all the coefficients from repeated visits'
order: 45
status: lean
lean: TopologyByExample.RankedTrace.Trials.determined
---
## Statement

Use the [chosen points](picks.md) and the same notation. If $y_n$
lies in $h[K]$ for infinitely many $n$, then
$J_k(h,t,t)=L_k$ for every $k$.

## Proof

Restrict to the indicated indices. Write $x=h(e(b))$ and
$y_n=h(e(v_n))$. The copy is compact and $e(v_n)\to e(b)$.
The distances $|y_n-x|$ and $|e(v_n)-e(b)|$ are comparable with
a fixed factor by differentiability in both directions.
Thus eventually $v_n,b$ have first differing indicator $j_n$.

For each $i$ the [earlier indicator test](centres.md) gives
$d_i(b)=d_i(a_n)$ eventually, so $b=a$. By the second requirement
in the choice of points, $a_n=a$ eventually. Hence $t_n=t$.
Both $u_n$ and $v_n$ flip the same binary indicator at $j_n$ relative
to $a$, and agree through that index. As in the
[isolation argument](isolation.md),
$$
 |e(v_n)-s_n|\le 2q_{j_n+1},\qquad |s_n-t|\ge q_{j_n}/2.
$$
Both inputs tend to $t$. Local Lipschitz continuity of $h$ and
the rapid decrease of the scales give, for every fixed $k$,
$$
 |g_n(s_n)-h(s_n)|=|h(e(v_n))-h(s_n)|\le |s_n-t|^{k+1}
$$
eventually.

Induct on $k$ to show that $J_k(h,t,t)=L_k$ and that
$J_k(g_n,t,t)$ eventually equals this value. Lower coefficients
already agree eventually. The [divided difference identity](jets.md)
allows cancellation of $(s_n-t)^k$. Since $J_k(h,t,\cdot)$ is
locally Lipschitz, for some fixed $C$ this gives
$$
 |J_k(g_n,t,s_n)-J_k(h,t,t)|\le C|s_n-t|.
$$
The upper error bound in the choice of points forces
$J_k(g_n,t,t)\to J_k(h,t,t)$, hence $L_k=J_k(h,t,t)$ is finite.
For $n+1>C$ the strict lower bound at any unequal coefficient
would contradict this inequality. This proves eventual equality. $\blacksquare$
