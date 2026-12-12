---
name: Local compactness of locally connected Polish CDH spaces with a countable dispersion set
kind: implication
hypotheses:
- completely-metrizable
- separable
- countable-dense-homogeneous
- has-countable-dispersion-set
- locally-connected
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_of_polish_cdh_cds_locallyConnected
---
## Statement

Let $X$ be a [separable](../properties/separable.md),
[completely metrizable](../properties/completely-metrizable.md),
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally connected](../properties/locally-connected.md), then it is
[locally compact](../properties/locally-compact.md).

## Proof

Since $X$ is second-countable, each [homeomorphism orbit](cdh-orbit-decomposition.md)
$O$ is clopen, homogeneous and countable dense homogeneous. It is completely
metrizable because it is closed, and locally connected because it is open.
Intersecting a countable dispersion set with $O$ gives one for $O$.

Suppose $O$ is not locally compact. By homogeneity, no point of $O$ has a
compact neighbourhood. Hence $O$ is
[punctiform](nowhere-locally-compact-separable-t2-cdh-cds-implies-punctiform.md).
Every path in $O$ has compact connected image and is therefore constant.
It follows that $O$ is
[discrete](locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete.md),
a contradiction.

Thus each point has a compact neighbourhood in its orbit. Since the orbit is
open, this is also a neighbourhood in $X$. $\blacksquare$
