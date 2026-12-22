---
name: Functions, semiregularity and σ-locally finite bases in sharp uniform metric bridge bouquets
kind: transfer
operator: sharp-uniform-metric-bridge-bouquet
clauses:
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
  - [result.semiregular]
status: lean
lean: TopologyByExample.MetricBridge.plain_functionallyHausdorffSpace_iff
lean_proof: >-
  ⟨(TopologyByExample.MetricBridge.plain_functionallyHausdorffSpace_iff (A := TopologyByExample.SequentialBridge.I) X).mpr,
  (TopologyByExample.MetricBridge.plain_functionallyHausdorffSpace_iff (A := TopologyByExample.SequentialBridge.I) X).mp,
  fun h ↦ by_contra fun hn ↦ TopologyByExample.MetricBridge.plain_not_t25Space (A := TopologyByExample.SequentialBridge.I) X hn h,
  (TopologyByExample.MetricBridge.plain_sigmaLocallyFiniteBase_iff (A := TopologyByExample.SequentialBridge.I) X).mpr,
  (TopologyByExample.MetricBridge.plain_sigmaLocallyFiniteBase_iff (A := TopologyByExample.SequentialBridge.I) X).mp,
  TopologyByExample.MetricBridge.plain_semiregularSpace (A := TopologyByExample.SequentialBridge.I) X⟩
---
## Statement

The [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md) over a space $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is, and it has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ has one. If the bouquet is a [Urysohn space](../properties/urysohn.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

Let $Y$ be the model of the bouquet, the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. The space $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md), and $P$ is closed and discrete. Write $\pi$ for the projection of the bouquet onto $Y$ and $(x,y)$ for the point over $y\in Y\setminus P$ in the copy with index $x$; write $(x,p)$ for the point $x$ of the base. For open sets $V\subseteq X$ and $U\subseteq Y$ with $U\cap P=\{p\}$ let $C(U,V)$ be the set of points $(x,y)$ with $x\in V$ and $y\in U$. These sets are open and form neighbourhood bases at the points of $X$. The space $X$ is a closed subspace of the bouquet. The three properties of the first two sentences of the statement pass to subspaces, so the bouquet has none of them unless $X$ has it.

*Functions.* Suppose that $X$ is functionally Hausdorff. Two points with different images in $Y$ are separated by the composition of $\pi$ with a continuous function on $Y$. The remaining pairs of distinct points are of the form $(x,y),(x',y)$ with $x\ne x'$ and $y\in\{p\}\cup(Y\setminus P)$. Take a continuous $f:X\to[0,1]$ with $f(x)\ne f(x')$ and a continuous $\varphi:Y\to[0,1]$ with $\varphi(y)=1$ that vanishes on the closed set $P\setminus\{p\}$. Let $F(z,t)=f(z)\varphi(t)$, and let $F$ be $0$ at the points of $P\setminus\{p\}$. The function $F$ is continuous on each set $C(U,X)$ and on the open part of each copy. It is continuous at a point $q\in P\setminus\{p\}$ because $|F|\le\varphi\circ\pi$ and $\varphi(q)=0$. It takes the distinct values $f(x)$ and $f(x')$ at the two points.

*Bases.* Suppose that $X$ has a σ-locally finite base $\bigcup_n\mathcal B_n$. The metrizable space $Y$ has a σ-locally finite base $\bigcup_n\mathcal M_n$. Fix a compatible metric on $Y$, a discrete family of open sets $E_q\ni q$ for $q\in P$, and write $E_{q,j}$ for the part of $E_q$ at distance less than $1/j$ from $q$. Shrinking the sets $E_q$, we may assume that their closures form a discrete family. For $n\in\mathbb N$ and $j\ge1$ consider the following families of open sets.

- The sets $C(E_{p,j},V)$ with $V\in\mathcal B_n$. A point $x\in X$ has a neighbourhood $V'$ in $X$ that meets only finitely many $V\in\mathcal B_n$, and $C(E_p,V')$ meets only the corresponding sets. The same holds on the open part of the copy with index $x$, since $x$ lies in only finitely many $V$. The set $\pi^{-1}(E_q)$ with $q\ne p$ meets none of them.
- The sets $\pi^{-1}(E_{q,j})$ with $q\in P\setminus\{p\}$. They form a locally finite family, since the sets $E_q$ do.
- The sets of all $(x,y)$ with $y\in M$, for $x\in X$ and those $M\in\mathcal M_n$ whose points all have distance at least $1/j$ from $P$. Each point of $X\cup P\setminus\{p\}$ has a neighbourhood that meets none of them, consisting of points whose image has distance less than $1/j$ from $P$. In the open part of a single copy they are locally finite because $\mathcal M_n$ is.

So each of the countably many families is locally finite. Together they form a base, by the description of the neighbourhoods of the three kinds of points.

*Semiregularity.* We show that every open neighbourhood $W$ of a point contains the interior of the closure of a smaller open neighbourhood $G$; then the regular open sets form a base. At a point $(x,y)$ with $y\notin P$ and at a point of $P\setminus\{p\}$ there is even a closed neighbourhood contained in $W$, because $Y$ is regular. Let $x\in X$ and $C(U_1,V)\subseteq W$ with $x\in V$ and $U_1\cap P=\{p\}$. Choose an open $U\ni p$ with $\overline U\subseteq U_1$, and let $G=C(U,V)$. A point of $\overline G$ has its image in $\overline U$, so it is not in $P\setminus\{p\}$. If it is $(x',y)$ with $y\notin P$, then $x'\in V$, because the open part of the copy with index $x'$ meets $G$, and so $(x',y)\in C(U_1,V)$. Finally let $x'\in X$ be an interior point of $\overline G$. Since $Y$ is [connected](../spaces/uniform-metric-bridge-tree/biconnected.md) with more than one point, $p$ is not isolated, and $P$ is closed and discrete. So every neighbourhood of $x'$ contains points $(x',y)$ with $y\notin P$. One of them lies in $\overline G$, and therefore $x'\in V$. Hence the interior of $\overline G$ is contained in $C(U_1,V)\subseteq W$. $\blacksquare$
