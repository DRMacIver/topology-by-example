---
property: locally-path-connected
value: true
when: [large, cofinite]
status: lean
lean: TopologyByExample.InfiniteChain.locallyPathConnected_of_cofinite
lean_proof: 'TopologyByExample.InfiniteChain.locallyPathConnected_of_cofinite o h_large'
---
At this cardinality all nonempty open sets in $Z$ are
[path connected](../../cofinite-topology/results/open-sets-path-connected.md).
Their residuals are finite, so
[local path connectedness transfers](../results/local-paths.md). $\blacksquare$
