---
property: sequentially-compact
value: true
status: lean
lean: TopologyByExample.HiddenValues.Swap.seqCompactSpace
---
Let $(z_n)$ be a sequence in $X$. We apply the theorem on [families that follow a rule outside countable sets](../../../theorems/families-following-a-rule-sequences.md) with $R=Z=C\times C$, $\rho_0(u,v)=(u+v,u)$ and $\rho(a,b)=(0,a)$. After passing to a subsequence, the root values of $z_n$ and the pairs of $z_n$ at every $t\in T$ converge to those of a point $z\in X$. Since the addition is continuous, the root values and the pairs of $\sigma(z_n)$ converge to those of $\sigma(z)$.

By the continuity property of $\lambda$ we have $\ell(z)\le\ell(z_n)$ and $\ell(\sigma(z))\le\ell(\sigma(z_n))$ for almost all $n$. So $z_n$ converges to $z$ and $\sigma(z_n)$ converges to $\sigma(z)$ in the layered topology. If $G^*$ is a basic neighbourhood of the orbit of $z$, then $z$ and $\sigma(z)$ belong to $G$, so $G$ contains the orbit of $z_n$ for almost all $n$. Hence the orbits of $z_n$ converge to the orbit of $z$. $\blacksquare$
