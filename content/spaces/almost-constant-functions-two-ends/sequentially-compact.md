---
value: true
status: lean
lean: TopologyByExample.HiddenValues.Cone.seqCompactSpace
---
Let $(x^n)$ be a sequence in $X$. If an end occurs infinitely often, then there is a constant subsequence. So we may assume that all $x^n$ are inner points, with root values $u^n$. We apply the theorem on [families that follow a rule outside countable sets](../../theorems/families-following-a-rule-sequences.md) to the index set $I$, where no index has a parent, and to $R=Z=C$ and $\rho_0=\mathrm{id}$. After passing to a subsequence, $u^n$ converges to some $u\in C$, and $x^n(i)$ converges to $f(i)$ for every $i\in I$, where $f:I\to C$ has the value $u$ outside a countable set. The heights $h(x^n)$ converge to $h(u)$.

First let $0<h(u)<1$. Then $f$ is an inner point with root value $u$, and $x^n$ converges to $f$ in the topology of $X$. If $\lambda(u)=e_k$ for the least index $k$ with $u_{2k+3}=1$, then $u^n$ agrees with $u$ up to the index $2k+3$ for almost all $n$, so $\ell(x^n)=\ell(f)$. Otherwise $\ell(f)=\bot$. In both cases $\ell(f)\le\ell(x^n)$ for almost all $n$. Now let $h(u)=j\in\{0,1\}$. Then the heights converge to $h(c_j)$, so $x^n$ converges to $c_j$ in the topology of $X$, and $\ell(c_j)=\bot$. By the theorem on [sequentially compact layered topologies](../../theorems/layered-topology-sequentially-compact.md) the space is sequentially compact. $\blacksquare$
