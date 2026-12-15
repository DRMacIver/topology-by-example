---
name: A space that is not strongly connected and is weakly contractible has at least three points
kind: implication
hypotheses:
- ~strongly-connected
- weakly-contractible
conclusion: at-least-three-points
status: lean
lean: TopologyByExample.ForbiddenTriples.T210
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T210 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is not strongly connected](../properties/strongly-connected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has at least three points](../properties/at-least-three-points.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is not countable](connected-countable-implies-strongly-connected.md). It follows that $X$ [is not finite](finite-implies-countable.md) and [has at least four points](infinite-implies-at-least-four-points.md).

Thus $X$ [has at least three points](at-least-four-points-implies-at-least-three-points.md). $\blacksquare$

## Examples

* [The two-point discrete space](../spaces/finite-discrete/index.md) has fewer than three points and is not strongly connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has fewer than three points and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not strongly connected and is weakly contractible.
