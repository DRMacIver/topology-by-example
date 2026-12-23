---
name: Nonconstant functions on a Jones chain
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.not_stronglyConnectedSpace
concerns:
  properties: [strongly-connected]
---
## Statement

Let $H$ and $K$ be disjoint closed subsets of a [completely regular](../properties/completely-regular.md) space $Y$ with $H\cup K\ne Y$. Then there is a nonconstant continuous real function on the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$. So the chain is not [strongly connected](../properties/strongly-connected.md).

## Proof

Let $y\in Y\setminus(H\cup K)$. Since $Y$ is completely regular, there is a continuous function $g\colon Y\to[0,1]$ with $g(y)=0$ and $g(x)=1$ for all $x\in H\cup K$. Put $f([0,x])=g(x)$ for $x\in Y$, and let $f=1$ on all other levels and at the two ends. The level $0$ meets the other levels only in classes of points of $H\cup K$, where $g=1$. So $f$ is well defined.

The function $x\mapsto f([n,x])$ is $g$ if $n=0$ and constant otherwise, so it is continuous for each $n$. Moreover $f=1$ on a neighbourhood of each end. By the definition of the open sets of the chain, $f$ is continuous. It takes the values $f([0,y])=0$ and $f(+\infty)=1$. $\blacksquare$
