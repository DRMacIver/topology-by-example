---
value: true
status: lean
lean: TopologyByExample.SmallDenseCube.metacompactSpace
---
For each $f\in D$ choose a pair $(F_f,n_f)$ such that $f$ is [twisted](index.md) over it. Let $\mathbf 0\in C$ be the function with all values $0$, and let $\mathbf 1_p\in C$ have the value $1$ exactly at $p$. The set
$$
N_f=\{g\in D: g(\mathbf 0)=f(\mathbf 0)\text{ and }g(\mathbf 1_{(x,n_f)})=f(\mathbf 1_{(x,n_f)})\text{ for all }x\in F_f\}
$$
is an open neighbourhood of $f$. Let $g\in N_f$ and $x\in F_f$. Since $f(\mathbf 1_{(x,n_f)})\ne f(\mathbf 0)$, the same holds for $g$. So $g$ depends on the value at $(x,n_f)$, that is, $(x,n_f)\in F_g\times\{0,\ldots,n_g\}$.

For a fixed $g$ this says that $F_f\subseteq F_g$, and $n_f\le n_g$ if $F_f\ne\varnothing$, for all $f$ with $g\in N_f$. All these $f$ depend only on the values of the argument on the finite set $F_g\times\{0,\ldots,n_g\}$, so there are only finitely many of them. Hence every point of $D$ lies in only finitely many of the sets $N_f$.

Given an open cover, choose for each $f$ a member $U_f$ of the cover with $f\in U_f$. The sets $N_f\cap U_f$ form a point-finite open cover that refines it. $\blacksquare$
