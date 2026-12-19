---
name: Homogeneity and separation in sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.separable]
  - [~result.homogeneous, arg1.locally-metrizable]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.LiphamSharp.bridge_locallyMetrizable
lean_proof: >-
  ⟨TopologyByExample.LiphamSharp.not_separableSpace X,
  TopologyByExample.LiphamSharp.bridge_locallyMetrizable X,
  TopologyByExample.LiphamSharp.separation X _ _ TopologyByExample.MetricBridge.cFrame.closed⟩
---
## Statement

For nonempty $X$, the [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md)
is nonseparable, can be [homogeneous](../properties/homogeneous.md) only if $X$ is
[locally metrizable](../properties/locally-metrizable.md), preserves complete regularity
and reflects normality and [paracompactness](../properties/paracompact.md).

## Proof

Write $Y$ for the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md),
$P$ for its closed discrete set of ports, $p$ for the port attached to $X$, and $i_x$
for the map of the copy indexed by $x$. The projection $\pi$ sending $i_x(y)$ to $y$ is
continuous by the neighbourhood descriptions, as is each $i_x$, and $\pi i_x$ is the identity.
Each $i_x$ is therefore an embedding. The projection is onto as $X$ is nonempty.
Its image is metrizable and [not Lindelöf](../spaces/countable-metric-bridge-tree/lindelof.md),
so it cannot be separable, since [separable metrizable spaces are second countable](separable-metrizable-implies-second-countable.md)
and hence [Lindelöf](second-countable-implies-lindelof.md). This rules out separability of the bouquet.

The copy of $X$ is the closed fibre $\pi^{-1}(p)$, with its original topology by the
neighbourhoods at its points. Thus [normality](closed-subspace-normal.md) and
[paracompactness](closed-subspace-paracompact.md) pass to it. The connected nondegenerate
space $Y$ cannot equal the discrete set $P$, so $i_x(Y\setminus P)$ is a nonempty open
metrizable subspace. In a homogeneous bouquet, its images under homeomorphisms cover the
bouquet. Their intersections with $X$ give metrizable neighbourhoods at every point of $X$.

Suppose $X$ is completely regular. To separate a point from the complement of a basic
neighbourhood, construct a continuous function to $[0,1]$ equal to one at the chosen point and zero
outside the neighbourhood.

- At a shared port take a function on $Y$ vanishing off its prescribed neighbourhood
  and compose with $\pi$.
- At $i_x(y)$ with $y\notin P$, take a function on the copy at $x$ supported on a closed
  neighbourhood inside the prescribed open set and missing $P$. Extend by zero elsewhere.
  This is continuous at the ports because the projection of the support is closed and misses them.
- At $x\in X$ take a basic neighbourhood given by $x\in V\subseteq X$ and $p\in U\subseteq Y$
  with $U\cap P=\{p\}$. Choose continuous $f:X\to[0,1]$ equal to one at $x$ and zero off $V$,
  and $g:Y\to[0,1]$ equal to one at $p$ with support inside $U$. Set
  $F(i_z(y))=f(z)g(y)$. The formula is continuous at the points of $X$ by the product
  neighbourhoods, continuous within each copy, and zero on a neighbourhood of each shared port.

The functions on $Y$ in all three cases exist by metrizability. $\blacksquare$
