---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_stronglyZeroDimensionalSpace
---
The [continuous height](results/height.md) $H$ gives disjoint zero sets
$H^{-1}(0)$ and $H^{-1}(1)$, using $H$ and $1-H$. Suppose a clopen set
$C$ contained the first and missed the second.

Using the [words $w(t,j)$](results/constant-colour.md), let $R$ consist
of those $t\in[0,1]$ having an open neighbourhood $V$ and an $N$ with
$w(s,j)\in C$ for every $s\in V$ and $j\ge N$. Define $S$ similarly
using the complement of $C$. These are disjoint open sets.

If some $t$ were in neither set, choose $s_n\to t$ and strictly
increasing $j_n$ with $w(s_n,j_n)$ alternately in and outside $C$.
Indeed, at step $n$ use the neighbourhood of radius $1/(n+1)$ about
$t$ and require $j_n$ to exceed all previous indices. Failure of
the two conditions permits either choice of membership. This
contradicts [eventual constancy](results/constant-colour.md).

Thus $R$ and $S$ cover $[0,1]$. Since $H(w(t,j))=t$, the endpoint
conditions imply $0\notin S$ and $1\notin R$. Both open sets are
therefore nonempty, contradicting connectedness. $\blacksquare$
