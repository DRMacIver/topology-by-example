---
value: false
status: lean
lean: TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
references:
  - {source: erdos-1940, locator: "pp. 734–735", note: "A dyadic version of the boundary construction."}
---
Suppose $U$ is a clopen neighbourhood of zero contained in the unit norm
ball. Starting with $u_0=0$, recursively choose the smallest $m_n\geq0$
for which
$$u_{n+1}=u_n+2^{-m_n}e_n\in U.$$
Openness guarantees such a choice. Since the $n$th coordinate of $u_n$
is zero and $U$ lies in the unit ball, $m_n>0$. Minimality gives
$$v_n=u_n+2\cdot2^{-m_n}e_n\notin U.$$
The bounded norms of the finite vectors $u_n$ imply that
$x=(2^{-m_n})_n$ is square summable. Thus $x\in E$ and $u_n\to x$ in norm.
Consequently $2^{-m_n}e_n=u_{n+1}-u_n\to0$, so $v_n\to x$ as well.
Closedness of both $U$ and its complement is a contradiction. Therefore
zero has no clopen neighbourhood contained in the unit ball. $\blacksquare$
