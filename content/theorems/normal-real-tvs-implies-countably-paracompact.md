---
name: Normal real topological vector spaces are countably paracompact
kind: implication
hypotheses: [normal, real-tvs-topology]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.RealVectorTopologySpace.countably_paracompact
---
## Statement

Every [normal](../properties/normal.md)
[real topological vector space](../properties/real-tvs-topology.md)
is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $E$ be such a space. If $E$ is indiscrete it is compact.
Otherwise take a [closed neighbourhood of zero](vector-interval-neighbourhood.md)
$C$ homeomorphic to $B\times I$ for some closed $B\subseteq E$,
where $I=[0,1]$. Both $B$ and $B\times I$ are normal.
By [Dowker's criterion](dowker-product-characterization.md), $B$
is countably paracompact. Since $I^2$ is compact metrizable,
$B\times I^2$ is [normal](product-normal-compact-regular-second-countable.md).
Applying Dowker's criterion to $(B\times I)\times I$ now shows that
$C$ itself is countably paracompact.

The dilates $nC$ for positive integers $n$ cover $E$ since $x/n\to 0$
for every $x\in E$. Each is closed and homeomorphic to $C$, so in
particular is countably metacompact. This property
[passes to the union](countably-metacompact-countable-closed-cover.md).
Normality then gives
[countable paracompactness](normal-countably-metacompact-implies-countably-paracompact.md). $\blacksquare$
