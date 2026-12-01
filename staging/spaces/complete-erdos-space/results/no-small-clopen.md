---
name: The obstruction to a clopen basis
status: lean
lean: TopologyByExample.CompleteErdos.no_small_clopen
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

There is no clopen set $U\subseteq E_c$ with $0\in U\subseteq\{x:\|x\|_2<1\}$.

## Proof

Suppose such a set exists. Starting with $u^{(0)}=0$, construct $u^{(n)}\in U$ supported in the first $n$ coordinates. At stage $n$, inserting $1/(d+1)$ in the zero coordinate $n$ converges back to $u^{(n)}$ as $d\to\infty$. Openness of $U$ therefore permits such an insertion. Choose the least successful index $d_n$ and call the resulting point $u^{(n+1)}$.

The index $d_n$ is positive: inserting $1$ makes the norm at least $1$, outside $U$. Minimality says that the point $v^{(n)}$ obtained instead by inserting $1/d_n$ lies outside $U$.

The sequence $u^{(n)}$ is nonnegative, increases coordinatewise and has norm less than $1$. The [monotone convergence theorem for $\ell^2$](../../../theorems/l2-monotone-bounded-convergence.md) gives a norm limit $u$, with $u^{(n)}_i\leq u_i$ for every $n,i$. Closedness of $E_c$ puts $u$ in $E_c$. Moreover,
$$\|v^{(n)}-u^{(n+1)}\|_2
=\frac1{d_n}-\frac1{d_n+1}
\leq\frac2{d_n+1}\leq2u_n.$$
The coordinates of an $\ell^2$ sequence tend to zero, so $v^{(n)}$ also converges in norm to $u$. Closedness of $U$ puts $u$ in $U$, while closedness of its complement puts $u$ outside $U$. This contradiction proves the claim. $\blacksquare$
