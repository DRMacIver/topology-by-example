---
name: Homogeneous hyperconnected spaces with countable dispersion sets are locally countable
kind: implication
hypotheses: [homogeneous, hyperconnected, has-countable-dispersion-set]
conclusion: locally-countable
status: lean
lean: TopologyByExample.DispersionHyperconnected.locally_countable
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [hyperconnected](../properties/hyperconnected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [locally countable](../properties/locally-countable.md).

## Proof

Given a point $x$, choose a [nonempty countable open set](hyperconnected-dispersion-small-open.md) $U$. Take a homeomorphism carrying some point of $U$ to $x$. The image of $U$ is a countable neighbourhood of $x$. $\blacksquare$
