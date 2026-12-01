---
value: false
status: lean
lean: TopologyByExample.CompleteErdosSpace.not_zeroDimensionalSpace
---
Suppose a clopen set $U$ contains $0$ and lies in the open unit ball.
Write $e_n$ for the $n$th unit coordinate vector.
Starting with $u_0=0$, choose recursively the largest positive dyadic value
$q_n=2^{-m_n}$ for which
$$u_{n+1}=u_n+q_ne_n\in U.$$
Such a value exists: the $n$th coordinate of $u_n$ is zero, the points
$u_n+2^{-m}e_n$ lie in $E_d$ and converge to $u_n$, and $U$ is open.
The largest value corresponds to the least possible exponent $m$.
Since $U$ lies in the unit ball, $q_n\ne1$. Maximality therefore gives
$$v_n=u_n+2q_ne_n\notin U,$$
and $v_n$ still belongs to $E_d$.

The partial sums $\sum_{k<n}q_k^2=\lVert u_n\rVert^2$ are bounded by $1$.
Thus $x=(q_k)_k$ belongs to $E_d$ and $u_n\to x$ in norm.
Closedness of $U$ gives $x\in U$. But $q_n\to0$, so
$v_n=u_{n+1}+q_ne_n\to x$ as well, contrary to openness of $U$.
There is no clopen neighbourhood of $0$ inside the unit ball, so $E_d$ is
not zero-dimensional. $\blacksquare$
