---
name: Disconnectedness and sequences in spaces with three layers
kind: general
concerns:
  properties: [totally-disconnected, totally-separated, scattered, sequentially-discrete]
status: lean
lean: TopologyByExample.ThreeLayers.transfer
---
## Statement

Let $L$, $A$ and $B$ be subsets of a space $Z$, and let $X=\Lambda_Z(L;A,B)$ be the [space with three layers](../glossary/three-layers.md). Suppose that $L$ is disjoint from $A\cup B$.

1. If $Z$ is [totally disconnected](../properties/totally-disconnected.md), then so is $X$.
2. If $Z$ is [totally separated](../properties/totally-separated.md) and $A\cap B=\varnothing$, then $X$ is totally separated.
3. If $Z$ is [scattered](../properties/scattered.md), then so is $X$.
4. If $Z$ is [sequentially discrete](../properties/sequentially-discrete.md), then so is $X$.

## Proof

We use that two different points with the same image under $\pi$ have the form $(z,0)$ and $(z,1)$.

*1.* Let $C\subseteq X$ be connected. The connected set $\pi(C)$ has at most one point. If $C$ has two points, then $C=\{(z,0),(z,1)\}$ for some $z$. But the upper layers separate these two points, a contradiction.

*2.* In this case $\pi$ is injective. Two different points of $X$ are separated by the preimage of a clopen set in $Z$ that separates their images.

*3.* Let $S\subseteq X$ be nonempty. There are a point $x\in S$ and an open set $U\subseteq Z$ with $U\cap\pi(S)=\{\pi(x)\}$. So $\pi^{-1}(U)\cap S$ contains besides $x$ at most one more point, and this point lies in a different upper layer than $x$. Hence $x$ is isolated in $S$.

*4.* Let $x_n\to x$ in $X$. Then $\pi(x_n)\to\pi(x)$, and so $\pi(x_n)=\pi(x)$ for all large $n$. If $x$ is in the lower layer, then $x_n=x$ for these $n$. If $x$ is in an upper layer, then $x_n$ lies in the same layer for all large $n$, and again $x_n=x$. $\blacksquare$
