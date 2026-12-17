---
name: A space that is totally disconnected and weakly contractible is injectively path connected
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T772
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T772 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is injectively path connected](../properties/injectively-path-connected.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is injectively path connected](subsingleton-implies-injectively-path-connected.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not injectively path connected and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not injectively path connected and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
