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

By the [excluded point characterisation for such spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md), there is a point $p \in X$ such that every singleton $\{y\}$ with $y \neq p$ is open. Hence no point other than $p$ is a limit point of $X$, so the first Cantor–Bendixson derived set satisfies $X^{(1)} \subseteq \{p\}$. The second derived set $(X^{(1)})'$ is therefore empty, so $X$ has Cantor–Bendixson rank at most $2$. $\blacksquare$
