---
name: A space that is totally disconnected and weakly contractible is arc connected
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T772
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T772 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is arc connected](subsingleton-implies-arc-connected.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not arc connected and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
