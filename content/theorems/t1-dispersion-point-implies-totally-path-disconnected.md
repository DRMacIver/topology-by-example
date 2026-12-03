---
name: T₁ spaces with a dispersion point are totally path disconnected
kind: implication
hypotheses: [t1, has-dispersion-point]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
---
## Statement

Every [T₁](../properties/t1.md) space with a [dispersion point](../properties/has-dispersion-point.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $p$ be a dispersion point of $X$. Then $X \setminus \{p\}$ is totally disconnected, meaning every connected subset of $X \setminus \{p\}$ has at most one point. By the [punctured-space criterion](dispersion-point-totally-path-disconnected.md), $X$ is totally path disconnected. $\blacksquare$
