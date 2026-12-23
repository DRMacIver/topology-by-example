---
name: Urysohn, regular and completely regular sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.MetricBridge.plain_separation_transfers
lean_proof: "TopologyByExample.MetricBridge.plain_separation_transfers (A := ℕ) X false"
---
## Statement

The [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md) over a space $X$ is a [Urysohn space](../properties/urysohn.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property.

## Proof

Let $Y$ be the model of the bouquet, the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. The space $Y$ is [metrizable](../spaces/countable-metric-bridge-tree/metrizable.md), and every subset of $P$ is closed. Write $\pi$ for the projection of the bouquet onto $Y$ and $(x,y)$ for the point over $y\in Y\setminus P$ in the copy with index $x$; write $(x,p)$ for the point $x$ of the base. For sets $V\subseteq X$ and $U\subseteq Y$ with $U\cap P\subseteq\{p\}$ let $C(U,V)$ be the set of points $(x,y)$ with $x\in V$ and $y\in U$. For open $U\ni p$ and open $V$ these sets are open, and they form neighbourhood bases at the points of $X$. If $U$ and $V$ are closed, so is $C(U,V)$.

All three properties pass to subspaces, and $X$ is a subspace of the bouquet. So the bouquet has none of them unless $X$ has it. Now assume that $X$ has the property in question.

*Urysohn.* We find closed neighbourhoods that separate two distinct points $z$ and $w$. If $\pi(z)\ne\pi(w)$, take inverse images under $\pi$ of disjoint closed neighbourhoods in $Y$. Otherwise $z=(x,y)$ and $w=(x',y)$ with $x\ne x'$ and $y\in\{p\}\cup(Y\setminus P)$. If $y\notin P$, let $U$ be a closed neighbourhood of $y$ in $Y$ that misses $P$, and use $\{x\}\times U$ and $\{x'\}\times U$. If $y=p$, let $U$ be a closed neighbourhood of $p$ with $U\cap P=\{p\}$, let $V$ and $V'$ be disjoint closed neighbourhoods of $x$ and $x'$ in $X$, and use $C(U,V)$ and $C(U,V')$.

*Regular.* Let $W$ be an open neighbourhood of a point $z$. If $z=(x,y)$ with $y\notin P$, then $W$ contains $\{x\}\times U$ for a closed neighbourhood $U$ of $y$ in $Y$ that misses $P$. If $z\in P\setminus\{p\}$, then $W$ contains $\pi^{-1}(U)$ for a closed neighbourhood $U$ of $z$ in $Y$. If $z\in X$, choose open $U_1\ni p$ and $V_1\ni z$ with $C(U_1,V_1)\subseteq W$, and closed neighbourhoods $U\subseteq U_1$ of $p$ and $V\subseteq V_1$ of $z$. Then $C(U,V)$ is a closed neighbourhood of $z$ contained in $W$.

*Completely regular.* Let $W$ be as before. We need a continuous function with values in $[0,1]$ that is $1$ at $z$ and vanishes off $W$. If $z=(x,y)$ with $y\notin P$, take a continuous $\varphi:Y\to[0,1]$ with $\varphi(y)=1$ that vanishes on $P$ and at all $y'$ with $(x,y')\notin W$, use it on the copy with index $x$, and take the value $0$ elsewhere. If $z\in P\setminus\{p\}$, compose $\pi$ with a function on $Y$. If $z\in X$ and $C(U_1,V_1)\subseteq W$, take continuous functions $f:X\to[0,1]$ with $f(z)=1$ that vanishes off $V_1$ and $\varphi:Y\to[0,1]$ with $\varphi(p)=1$ that vanishes off $U_1$. Put $F(x,y)=f(x)\varphi(y)$ and let $F$ be $0$ on $P\setminus\{p\}$. This function is continuous on $C(U_1,X)$, which is open, and it vanishes on the open set $\pi^{-1}(Y\setminus\operatorname{supp}\varphi)$. We may choose $\varphi$ with closed support inside $U_1$. Then these two open sets cover the bouquet, so $F$ is continuous. $\blacksquare$
