---
name: Compact neighbourhoods and countable dispersion in locally connected pathless spaces
kind: implication
hypotheses: [locally-connected, t2, has-countable-dispersion-set, totally-path-disconnected, ~has-isolated-point]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.DispersionNetwork.nowhere
---
## Statement

A locally connected Hausdorff space with a countable dispersion set,
no isolated points and no nonconstant paths is nowhere locally compact.

## Proof

Suppose that $K$ is a compact neighbourhood of $x$. Its component $C$
containing $x$ is closed in $K$, hence compact. By local connectedness,
$C$ contains a connected open neighbourhood of $x$. As in the
[local metrization argument](locally-compact-locally-connected-t2-countable-dispersion-implies-locally-metrizable.md),
$C$ is metrizable.

The interior of $C$ is thus an open subspace of a compact metric space,
so it is completely metrizable. It is locally connected and has no
nonconstant paths. By the
[metric argument](locally-connected-metrizable-pathless-no-isolated-implies-nowhere-locally-compact.md)
it is discrete. This makes $x$ isolated in the original space. $\blacksquare$
