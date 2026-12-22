---
name: The upper half of a Jones chain need not be completely regular
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.not_completelyRegularSpace_half
---
## Statement

Let $Y$ be a [countably compact](../properties/countably-compact.md) space and let $H,K\subseteq Y$ be disjoint closed sets such that any open sets $U\supseteq H$ and $W\supseteq K$ have closures that meet. Then the upper half $J_+(Y,H,K)$ of the [Jones chain](../glossary/jones-chain.md) is not [completely regular](../properties/completely-regular.md).

## Proof

The set $[0,H]$ is closed and does not contain $+\infty$. Let $f$ be a continuous real function on $J_+(Y,H,K)$. We show that $f(+\infty)=f([0,u])$ for some $u\in H$. So $f$ does not separate $+\infty$ from $[0,H]$.

*Claim.* Let $F$ be a continuous map from $Y$ to a metrizable space $M$. Then $F(u)=F(v)$ for some $u\in H$ and $v\in K$.

The sets $F(H)$ and $F(K)$ are countably compact and metrizable, so they are compact. Suppose that they are disjoint. Then they have open neighbourhoods $A$ and $B$ in $M$ with $\overline A\cap\overline B=\emptyset$. The open sets $F^{-1}(A)\supseteq H$ and $F^{-1}(B)\supseteq K$ have closures contained in the disjoint sets $F^{-1}(\overline A)$ and $F^{-1}(\overline B)$. This contradicts the hypothesis.

We apply the claim to $F(y)=(f([n,y]))_{n\ge0}$, a continuous map to $\mathbb R^{\mathbb N}$. There are $u\in H$ and $v\in K$ with $f([n,u])=f([n,v])$ for all $n\ge0$. If $n$ is even, then $[n,u]=[n+1,u]$. If $n$ is odd, then $[n,v]=[n+1,v]$, so $f([n,u])=f([n,v])=f([n+1,v])=f([n+1,u])$. So $f([n,u])=f([0,u])$ for all $n\ge0$. The points $[n,u]$ converge to $+\infty$, hence $f(+\infty)=f([0,u])$. $\blacksquare$
