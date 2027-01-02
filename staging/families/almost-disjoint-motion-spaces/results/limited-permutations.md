---
name: Limited permutations
order: 3
status: lean
lean: TopologyByExample.AlmostDisjointMotion.Many.admissible_properties
---
## Statement

Fix $a_n,b_n,\chi_r,\Lambda_n,\pi_n,Y_n,t_n,s_n$ as in the theorem on [stages](stages.md). Call $g\in G$ *limited* from $N$ on if $\pi_{n+1}(g)\in\{\pi_n(g),\pi_n(g)s_n\}$ for all $n\ge N$. Call a permutation $h$ of $X$ *limited* if there are $N\in\mathbb N$ and
$p_0,p_1,\dots\in G$ such that $p_m$ is limited from $N$ on for all large $m$ and, for every $x\in X$, $p_mx=h(x)$ for all large $m$.

1. Every limited permutation has finite order.
2. If $\rho_0(g)=1$ for all $g\in G$, then every limited permutation has a fixed point.
3. Some permutation of $X$ is not limited.

## Proof

*Claim. If $g$ is limited from $N$ on, $M\ge N$, and $x\in X$ is fixed by $s_n$ for all $n\ge M$, then $gx=\pi_M(g)x$.* By induction $\pi_n(g)x=\pi_M(g)x$ for all $n\ge M$, since $\pi_n(g)s_nx=\pi_n(g)x$. For large
$n$ we have $g\in\Lambda_n$ and $\pi_n(g)=g$.

*Assertion 1.* Let $g$ be limited from $N$ on. Since $s_n$ commutes with $\pi_n(g)\in\Lambda_n$ and $s_n^2=1$, we have $\pi_{n+1}(g)^2=\pi_n(g)^2$ for all $n\ge N$. Therefore $g^2=\pi_N(g)^2$. Let $k$ be the
order of the finite group $\Lambda_N$. Then $g^{2k}=\pi_N(g)^{2k}=1$.

Let $h$ be a limited permutation, with $N$ and $(p_m)$ as in the definition, and let $x\in X$. By induction on $i$ we have $p_m^ix=h^i(x)$ for all large $m$. Hence $h^{2k}(x)=p_m^{2k}x=x$ for suitable $m$. The number $2k$ does
not depend on $x$.

*Assertion 2.* By property 2 of the [stages](stages.md) there is $y\in Y_N$ that is fixed by all elements of $\Lambda_N=\Lambda_N\cap\ker\rho_0$. By property 5 all $s_n$ with $n\ge N$ fix $y$. So for
all large $m$ we have $p_my=\pi_N(p_m)y=y$ by the claim. Hence $h(y)=y$.

*Assertion 3.* Let $h$ exchange two different points $a$ and $b$ and fix all other points. Suppose that $h$ is limited, with $N$ and $(p_m)$ as above. By property 3 of the stages, with $g=1$, the sets $Y_n$ are
pairwise disjoint. So there is $M\ge N$ with $a,b\notin Y_M$ and $s_na=a$ for all $n\ge M$. Let $y\in Y_M$ be a point that is fixed by no element of $\Lambda_M$ except $1$. By property 5 all $s_n$ with $n\ge M$ fix $y$. For large $m$
we have $y=h(y)=p_my=\pi_M(p_m)y$, and hence $\pi_M(p_m)=1$. Then $p_ma=\pi_M(p_m)a=a$, whereas $p_ma=h(a)=b$ for large $m$. This is a contradiction. $\blacksquare$
