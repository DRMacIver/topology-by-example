---
name: Continuous functions on a Jones chain agree at the ends
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.apply_neg_eq_apply_pos
---
## Statement

Let $Y$ be a [countably compact](../properties/countably-compact.md) space and let $H,K\subseteq Y$ be disjoint closed sets such that any open sets $U\supseteq H$ and $W\supseteq K$ have closures that meet. Then every continuous map $f$ from the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ to a metrizable space satisfies $f(-\infty)=f(+\infty)$.

## Proof

*Claim.* Let $F$ be a continuous map from $Y$ to a metrizable space $M$. Then $F(u)=F(v)$ for some $u\in H$ and $v\in K$.

The sets $F(H)$ and $F(K)$ are countably compact and metrizable, so they are compact. Suppose that they are disjoint. Then they have open neighbourhoods $A$ and $B$ in $M$ with $\overline A\cap\overline B=\emptyset$. The open sets $F^{-1}(A)\supseteq H$ and $F^{-1}(B)\supseteq K$ have closures contained in the disjoint sets $F^{-1}(\overline A)$ and $F^{-1}(\overline B)$. This contradicts the hypothesis.

We apply the claim to $F(y)=(f([n,y]))_{n\in\mathbb Z}$, a continuous map to a countable product of metrizable spaces, which is metrizable. There are $u\in H$ and $v\in K$ with $f([n,u])=f([n,v])$ for all $n$. We show that $f([n,u])=f([n+1,u])$ for all $n$. If $n$ is even, then $[n,u]=[n+1,u]$. If $n$ is odd, then $[n,v]=[n+1,v]$, so
$$f([n,u])=f([n,v])=f([n+1,v])=f([n+1,u]).$$
So $f([n,u])$ does not depend on $n$. The points $[n,u]$ converge to $+\infty$ as $n\to\infty$ and to $-\infty$ as $n\to-\infty$. Hence $f(+\infty)=f([0,u])=f(-\infty)$. $\blacksquare$

In particular $J(Y,H,K)$ is not [functionally Hausdorff](../properties/functionally-hausdorff.md). It is not [completely regular](../properties/completely-regular.md), since the set $\{-\infty\}$ is closed. It is not [totally separated](../properties/totally-separated.md) either, because the characteristic function of an open and closed set is continuous.
