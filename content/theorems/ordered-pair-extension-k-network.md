---
name: The countability criterion for $k$-networks on ordered pair extensions
kind: general
concerns: {properties: [compact, zero-dimensional, t2, countable, sigma-locally-finite-k-network]}
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.knetwork_iff
---
## Statement

For compact zero-dimensional Hausdorff $X$, the [ordered pair extension](ordered-pair-extension.md) has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) if and only if $X$ is countable.

## Proof

Suppose the extension has such a network. By [counting compact open traces](compact-open-traces-k-network.md) along the inclusion of $X$, the compact open subsets of the extension have only countably many traces on $X$. For distinct $a,b\in X$, the [patch at $p_{ab}$](ordered-pair-extension-compact-charts.md) has trace $X\setminus\{a,b\}$. Thus there are only countably many two-element subsets of $X$. Unless $X$ has at most one point these subsets cover $X$.

Conversely, if $X$ is countable, so is its extension. Cover the extension with countably many compact open Hausdorff patches. A countable compact Hausdorff space is second countable, so the union of bases for the patches gives a countable basis of the extension. Every basis is a $k$-network. $\blacksquare$
