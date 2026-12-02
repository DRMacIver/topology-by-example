---
name: Failure of collectionwise normality
status: lean
lean: TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
references:
  - {source: bing-1951-metrization, locator: "Example H, pp. 185–186"}
---
## Statement

Bing's Example H is not collectionwise normal.

## Proof

The singletons $\{x_p\}$ form a discrete family of closed sets. Pairwise
disjoint open expansions would contain a choice of spikes, one at each
$x_p$. The [common-point theorem](infinite-spikes.md) gives a point in
infinitely many of those spikes, contradicting disjointness.
$\blacksquare$
