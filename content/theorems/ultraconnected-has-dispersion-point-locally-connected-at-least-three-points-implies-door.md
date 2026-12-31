---
name: Ultraconnected locally connected spaces with a dispersion point and at least three points are door spaces
kind: implication
hypotheses: [ultraconnected, has-dispersion-point, locally-connected, at-least-three-points]
conclusion: door
status: lean
lean: TopologyByExample.doorSpace_of_ultraconnected_dispersion_locallyConnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md), [locally connected](../properties/locally-connected.md) space with a [dispersion point](../properties/has-dispersion-point.md) and [at least three points](../properties/at-least-three-points.md) is a [door space](../properties/door.md).

## Proof

By the [excluded point characterisation for such spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md), there is a point $p \in X$ such that every subset of $X$ omitting $p$ is open. For any $S \subseteq X$, either $p \notin S$, in which case $S$ is open, or $p \in S$, in which case $p \notin X \setminus S$ so $X \setminus S$ is open and $S$ is closed. $\blacksquare$
