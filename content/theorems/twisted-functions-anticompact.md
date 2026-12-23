---
name: Compact sets of twisted cylinder functions are finite
kind: general
concerns:
  properties: [anticompact]
status: lean
lean: TopologyByExample.TwistedFunctions.anticompactSpace
---
## Statement

Let $K$ be a [scalar ring](../glossary/twisted-cylinder-functions.md). Then the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) $T(K)$ is [anticompact](../properties/anticompact.md).

## Proof

Let $C\subseteq T(K)$ be infinite. We show that $C$ is not compact. Since supports are finite and different functions have different numbers $c_f$, we can choose $f_0,f_1,\dots\in C$ such that $c_{f_j}$ does not belong to the support of $f_k$ for $k<j$. We write $c_k$ for $c_{f_k}$. As $c_k$ belongs to the support of $f_k$, the numbers $c_k$ are different.

*Claim.* For every $m$ there is a set $s_m\subseteq\{c_k:k\ge m\}$ with $\|f_k(s_m)-f_k(\varnothing)\|\ge\frac12$ for all $k\ge m$.

Define finite sets $S_m\subseteq S_{m+1}\subseteq\cdots$ with $S_k\subseteq\{c_m,\dots,c_{k-1}\}$. Let $S_m=\varnothing$. If $\|f_k(S_k)-f_k(\varnothing)\|\ge\frac12$, let $S_{k+1}=S_k$. Otherwise let $S_{k+1}=S_k\cup\{c_k\}$. In the second case $f_k(S_{k+1})=f_k(S_k)+1$, since $c_k\notin S_k$ and $c_k\notin F_{f_k}$. As $\|1\|=1$, the triangle inequality gives $\|f_k(S_{k+1})-f_k(\varnothing)\|\ge\frac12$. So this holds in both cases. Let $s_m$ be the union of the sets $S_k$. The elements of $s_m\setminus S_{k+1}$ are numbers $c_j$ with $j>k$, and these are not in the support of $f_k$. So $f_k(s_m)=f_k(S_{k+1})$. This proves the claim.

Suppose that $C$ is compact. Then there is $g\in C$ such that every neighbourhood of $g$ contains $f_k$ for infinitely many $k$. As the support of $g$ is finite, there is $m$ such that $c_k$ is not in the support of $g$ for $k\ge m$. So $g(s_m)=g(\varnothing)$, and $\{h:\|h(s_m)-h(\varnothing)\|<\frac12\}$ is a neighbourhood of $g$. By the claim it contains no $f_k$ with $k\ge m$. This is a contradiction. $\blacksquare$
