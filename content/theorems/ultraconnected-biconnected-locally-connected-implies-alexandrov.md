---
name: Ultraconnected biconnected locally connected spaces are Alexandrov
kind: implication
hypotheses: [ultraconnected, biconnected, locally-connected]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_ultraconnected_biconnected_locallyConnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md), [biconnected](../properties/biconnected.md), [locally connected](../properties/locally-connected.md) space is [Alexandrov](../properties/alexandrov.md).

## Proof

If $X$ is finite, then [it is Alexandrov](finite-implies-alexandrov.md).

Suppose $X$ is infinite. Since [ultraconnected biconnected spaces without a dispersion point are finite](ultraconnected-biconnected-not-dispersion-implies-finite.md), $X$ has a dispersion point. Because $|X| \ge 3$, the [excluded point characterisation for ultraconnected locally connected dispersion spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md) gives a point $p \in X$ such that a subset of $X$ is open if and only if it equals $X$ or omits $p$. Any intersection of open sets either equals $X$ (if every factor equals $X$) or omits $p$, hence is open. $\blacksquare$
