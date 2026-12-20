---
name: Splitting a nonisolated point destroys the closed coincidence property
kind: general
concerns:
  properties: [k2-hausdorff, compact, t2]
  spaces: [omega-one-plus-one-doubled-endpoint, double-ultrafilter]
status: lean
lean: TopologyByExample.WithOrigins.not_kTwoHausdorff
---
## Statement

Take a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $K$ and a nonisolated point $p$. In the disjoint sum of two or
more copies of $K$, identify corresponding points except those over
$p$. The quotient fails to be [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The maps of $K$ into the quotient coming from two distinct copies are
continuous. They agree precisely on $K\setminus\{p\}$, which is not
closed since $p$ is nonisolated. $\blacksquare$
