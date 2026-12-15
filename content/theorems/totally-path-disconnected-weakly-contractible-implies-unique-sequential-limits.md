---
name: A space that is totally path disconnected and weakly contractible has unique sequential limits
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-contractible
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.ForbiddenTriples.T587
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T587 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md) and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has unique sequential limits. $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is totally path disconnected and does not have unique sequential limits.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) does not have unique sequential limits and is weakly contractible.
