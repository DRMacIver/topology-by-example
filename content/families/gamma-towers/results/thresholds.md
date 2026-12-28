---
name: 'Slowly increasing thresholds'
order: 16
status: lean
lean: TopologyByExample.GammaTowers.Chain.thresholds
---
## Statement

For $j<i<\omega_1$ write $d_{ji}=|C_j\setminus C_i|$.
There are functions $f_i\colon\mathbb N\to\mathbb N$ tending
to infinity such that eventually
$$
 f_i(n)\le |C_i\cap[0,n)|
$$
and, for each $j<i$, eventually
$$
 f_i(n)\le |C_i\cap E_j\cap[0,n)|,\qquad
 f_i(n)+d_{ji}\le f_j(n).
$$

## Proof

Choose $f_i$ by recursion on $i$. The first upper bound tends
to infinity. So do the two bounds arising from each $j<i$,
since $E_j$ is infinite and almost contained in $C_i$ and
$f_j$ tends to infinity. In the last inequality use
$\max(0,f_j(n)-d_{ji})$ as upper bound and omit the finitely
many $n$ at which $f_j(n)<d_{ji}$.

List the countably many bounds with repetitions. Choose
strictly increasing $N_m$ so that from $N_m$ onwards the first
$m$ bounds are at least $m$. Put $f_i(n)=m$ on
$[N_m,N_{m+1})$ and $0$ before $N_0$. This meets every
requirement eventually. $\blacksquare$
