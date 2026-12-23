---
name: Urysohn, regular and completely regular loose uniform metric bridge bouquets
kind: transfer
operator: loose-uniform-metric-bridge-bouquet
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.MetricBridge.plain_separation_transfers
lean_proof: "TopologyByExample.MetricBridge.plain_separation_transfers (A := TopologyByExample.SequentialBridge.I) X true"
---
## Statement

The [loose uniform metric bridge bouquet](../operators/loose-uniform-metric-bridge-bouquet.md) over a space $X$ is a [Urysohn space](../properties/urysohn.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property.

## Proof

Let $Y$ be the model, the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), let $P$ be its set of apexes, $p$ the apex that is replaced by the base and $p_1$ the apex with the star neighbourhoods. The set underlying the bouquet also carries the topology of the [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md), called the sharp topology here. It is coarser than the topology of the bouquet, and the two differ only at $p_1$: an open set of the bouquet that does not contain $p_1$ is open in the sharp topology.

All three properties pass to subspaces, and $X$ is a subspace of the bouquet. So the bouquet has none of them unless $X$ has it. If $X$ has one of them, then so has the [sharp topology](sharp-uniform-metric-bridge-bouquet-urysohn-regular.md).

A finer topology than a Urysohn one is Urysohn, which settles the first property. For the other two let $W$ be an open neighbourhood of a point $z$. If $z\ne p_1$, then $W\setminus\{p_1\}$ is a neighbourhood of $z$ in the sharp topology. It contains a closed neighbourhood in the sharp topology if $X$ is regular, and there is a function that is continuous for the sharp topology, equals $1$ at $z$ and vanishes off $W\setminus\{p_1\}$ if $X$ is completely regular. Both serve for the finer topology of the bouquet.

Now let $z=p_1$, and let $D$ be a closed neighbourhood of $p_1$ in $Y$ with $D\cap P=\{p_1\}$. For each $x\in X$ the points of $D$ whose image in the copy with index $x$ lies in $W$ form a neighbourhood of $p_1$ in $Y$. The space $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md), so there is a continuous $\varphi_x:Y\to[0,1]$ with $\varphi_x(p_1)=1$ that vanishes off this neighbourhood. Let $F$ be the function on the bouquet that agrees with $\varphi_x$ on the copy with index $x$ for each $x$, and that is $1$ at $p_1$ and $0$ at the other points of $P\setminus\{p\}$. It is well defined, because every $\varphi_x$ is $1$ at $p_1$ and $0$ at the other points of $P$. It is continuous on the open part of each copy. It vanishes on the inverse image of the open set $Y\setminus D$, which contains $X$ and all points of $P\setminus\{p,p_1\}$. For $\varepsilon>0$ the points where $F>1-\varepsilon$ form a star neighbourhood of $p_1$. So $F$ is continuous, it is $1$ at $p_1$, and it vanishes off $W$. The set where $F\ge\frac12$ is a closed neighbourhood of $p_1$ contained in $W$. $\blacksquare$
