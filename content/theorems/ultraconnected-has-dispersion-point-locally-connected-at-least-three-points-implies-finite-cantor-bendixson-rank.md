---
name: Ultraconnected locally connected spaces with a dispersion point and at least three points have finite Cantor–Bendixson rank
kind: implication
hypotheses: [ultraconnected, has-dispersion-point, locally-connected, at-least-three-points]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.finiteCBRank_of_ultraconnected_dispersion_locallyConnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md), [locally connected](../properties/locally-connected.md) space with a [dispersion point](../properties/has-dispersion-point.md) and [at least three points](../properties/at-least-three-points.md) has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

By the [excluded point characterisation for such spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md), there is a point $p \in X$ such that every singleton $\{y\}$ with $y \neq p$ is open. Hence every point other than $p$ is isolated, so the first Cantor–Bendixson derivative satisfies $X^{(1)} \subseteq \{p\}$. A set with at most one point has no nonisolated points, so $X^{(2)} = (X^{(1)})' = \varnothing$. $\blacksquare$
