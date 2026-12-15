---
name: Locally 1-Euclidean spaces have no isolated points
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: ~has-isolated-point
status: lean
lean: TopologyByExample.SatV3.not_hasIsolatedPoint_of_charts
---
## Statement

A [locally 1-Euclidean](../properties/locally-one-euclidean.md) space has no [isolated point](../properties/has-isolated-point.md).

## Proof

Suppose $\{x\}$ is open in $X$, and let $e$ be a homeomorphism from an open neighbourhood $N$ of $x$ onto an open subset $e(N)$ of $\mathbb{R}$. The set $\{x\}$ is open in $N$, so $\{e(x)\}$ is open in $e(N)$, hence open in $\mathbb{R}$. But no singleton is open in $\mathbb{R}$. $\blacksquare$
