---
property: sequentially-compact
value: true
status: lean
lean: TopologyByExample.HiddenValues.Tree.seqCompactSpace
---
We apply the theorem on [families that follow a rule outside countable sets](../../../theorems/families-following-a-rule-sequences.md) with $R=C$, $Z=C\times C$, $\rho_0(u)=(0,u)$ and $\rho(a,b)=(0,a)$. Every sequence in $X$ has a subsequence for which the root values $u^k$ and the pairs $(a^k_t,b^k_t)$ for all $t\in T$ converge to those of a point $(u,x)\in X$. Then $s_t$ converges for every $t\in T$, so the subsequence converges to $(u,x)$ in $X$. By the continuity property of $\lambda$ we have $\lambda(u)\le\lambda(u^k)$ for almost all $k$. So the layered topology [is sequentially compact](../../../theorems/layered-topology-sequentially-compact.md). $\blacksquare$
