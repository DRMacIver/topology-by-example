---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.not_monotoneNormal
---
Suppose $\mu$ is a monotone normality operator. We construct decreasing subspaces $H=K_0\supseteq K_1\supseteq\cdots$ of finite codimension and vectors $x_n\in K_n$ of norm greater than $n$. Such a vector exists since $K_n$ is infinite-dimensional. Put
$$
W_n=\mu(x_n,H\setminus\{0\}).
$$
Choose finitely many continuous linear functionals such that every vector agreeing with $x_n$ on those functionals belongs to $W_n$. This is possible by the definition of the weak topology. Intersect $K_n$ with their kernels to form $K_{n+1}$. Then $x_n-K_{n+1}\subseteq W_n$.

We claim that $x_n$ converges weakly to zero. For any weakly open neighbourhood $U$ of zero, choose a linear map $L$ into a finite-dimensional space with $\ker L\subseteq\mu(0,U)$, again using finitely many functionals. The decreasing sequence $L(K_n)$ eventually stabilizes. Thereafter choose $y\in K_{n+1}$ with $Ly=Lx_n$. Then $x_n-y$ belongs to both $W_n$ and $\mu(0,U)$, forcing $x_n\in U$. This proves the claim.

A convergent sequence together with its limit is compact. The resulting weakly compact set is [norm bounded](results/compact-sets-bounded.md), contradicting the choice of $x_n$. $\blacksquare$
