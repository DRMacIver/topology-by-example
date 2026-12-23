---
name: Separation axioms in countable metric bridge bouquets
kind: transfer
operator: countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.MetricBridge.final_separation_transfers
lean_proof: "TopologyByExample.MetricBridge.final_separation_transfers (A := ℕ) X"
---
## Statement

Let $X$ be a nonempty space. If $X$ is [Hausdorff](../properties/t2.md), then so is the [countable metric bridge bouquet](../operators/countable-metric-bridge-bouquet.md) over $X$. The bouquet is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If the bouquet is [normal](../properties/normal.md) or [paracompact](../properties/paracompact.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

Let $Y$ be the model, the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. The space $Y$ is [metrizable](../spaces/countable-metric-bridge-tree/metrizable.md), and every subset of $P$ is closed. For $x\in X$ let $c_x$ be the map of $Y$ onto the copy with index $x$, so that $c_x(p)=x$ and $c_x(q)=q$ for $q\in P\setminus\{p\}$. A subset $S$ of the bouquet is open if and only if $S\cap X$ is open in $X$ and $c_x^{-1}(S)$ is open in $Y$ for all $x\in X$, and the same holds with "closed" in place of "open". In particular $X$ is a closed subspace.

The properties of the statement pass to subspaces, except that normality and paracompactness pass to closed subspaces only. This proves every implication from the bouquet to $X$. For the converses fix a closed neighbourhood $D_q$ of each $q\in P$ in $Y$ with $D_q\cap P=\{q\}$.

*Hausdorff, Urysohn and functionally Hausdorff spaces.* The underlying set also carries the topology of the [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md). The inclusion of $X$ and all the maps $c_x$ are continuous for that topology, so it is coarser than the topology of the bouquet. It is [Hausdorff](sharp-countable-metric-bridge-bouquet-separation.md), [Urysohn](sharp-countable-metric-bridge-bouquet-urysohn-regular.md) or [functionally Hausdorff](sharp-countable-metric-bridge-bouquet-functional-separation.md) if $X$ is, and the three properties pass to finer topologies.

*Neighbourhoods.* Let $W$ be an open neighbourhood of a point $z$. If $z=c_x(y)$ with $y\notin P$, then $W$ contains $c_x(K)$ for a closed neighbourhood $K$ of $y$ in $Y$ that misses $P$, and $c_x(K)$ is a closed neighbourhood of $z$. If $z=q\in P\setminus\{p\}$, choose for each $x$ a closed neighbourhood $K_x\subseteq D_q$ of $q$ with $c_x(K_x)\subseteq W$. The union of the sets $c_x(K_x)$ is a closed neighbourhood of $z$ in $W$.

*Regular.* Let $z\in X$, and let $V$ be an open neighbourhood of $z$ in $X$ whose closure $\overline V$ in $X$ is contained in $W$. For $x\in\overline V$ choose an open $U_x\ni p$ with $\overline{U_x}\subseteq D_p\cap c_x^{-1}(W)$. The union of the sets $c_x(U_x)$ with $x\in V$ is open. It is contained in the union of the sets $c_x(\overline{U_x})$ with $x\in\overline V$, which is closed, since its trace on $X$ is $\overline V$ and its traces on the copies are closed. So $W$ contains a closed neighbourhood of $z$.

*Completely regular.* We need a continuous function to $[0,1]$ that is $1$ at $z$ and vanishes off $W$. For $z=c_x(y)$ with $y\notin P$, take a function on $Y$ that vanishes on $P$ and off $c_x^{-1}(W)$ and is $1$ at $y$, and extend it by $0$ to the other copies. For $z=q\in P\setminus\{p\}$ take for each $x$ a continuous $\varphi_x:Y\to[0,1]$ with $\varphi_x(q)=1$ that vanishes off $D_q\cap c_x^{-1}(W)$; the function that is $\varphi_x$ on each copy is well defined and continuous. For $z\in X$ take a continuous $f:X\to[0,1]$ with $f(z)=1$ that vanishes off $W\cap X$. For each $x\in X$ take a continuous $\varphi_x:Y\to[0,1]$ with $\varphi_x(p)=1$ that vanishes off $D_p$ and, if $x\in W$, also off $c_x^{-1}(W)$. Put $F(c_x(y))=f(x)\varphi_x(y)$. Then $F$ agrees with $f$ on $X$, it is $0$ on $P\setminus\{p\}$, and it is continuous on every copy. So it is continuous, and it vanishes off $W$.

*Semiregular.* It is enough that every open neighbourhood $W$ of a point $z$ contains the interior of the closure of a smaller open neighbourhood of $z$. For $z\notin X$ there is a closed neighbourhood in $W$. Let $z\in X$ and $V=W\cap X$. For $x\in V$ choose an open $U_x\ni p$ with $\overline{U_x}\subseteq D_p\cap c_x^{-1}(W)$, and let $G$ be the union of the sets $c_x(U_x)$ with $x\in V$. It is open. The union of $X$ and of the sets $c_x(\overline{U_x})$ with $x\in V$ is closed, so it contains $\overline G$. Hence $\overline G\setminus X\subseteq W$. Let $x\in X$ be an interior point of $\overline G$. The space $Y$ is [connected](../spaces/countable-metric-bridge-tree/biconnected.md) with more than one point, so $p$ is not isolated in $Y$. Therefore $\overline G$ contains a point $c_x(y)$ with $y\notin P$, and so $x\in V\subseteq W$. $\blacksquare$
