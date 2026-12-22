---
name: Compact neighbourhoods in locally connected totally path disconnected metric spaces
kind: implication
hypotheses: [metrizable, locally-connected, totally-path-disconnected, ~has-isolated-point]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated
---
## Statement

Every [metrizable](../properties/metrizable.md),
[locally connected](../properties/locally-connected.md),
[totally path disconnected](../properties/totally-path-disconnected.md) space
without [isolated points](../properties/has-isolated-point.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Let $K$ be a compact subset of such a space $X$. Its interior $U$ in
$X$ is open in the compact metric space $K$, so it is
[completely metrizable](g-delta-completely-metrizable.md). It is locally
connected as an open subspace of $X$ and inherits total path
disconnectedness. Hence [$U$ is discrete](locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete.md).
Any point of $U$ would be isolated in $X$ since $U$ is open there.
Thus $K$ has empty interior. $\blacksquare$
