---
name: A space that is extremally disconnected and weakly contractible is locally connected
kind: implication
hypotheses:
- extremally-disconnected
- weakly-contractible
conclusion: locally-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T397
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T397 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is extremally disconnected](../properties/extremally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is locally connected](../properties/locally-connected.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is hyperconnected](extremally-disconnected-connected-implies-hyperconnected.md). Thus $X$ [is locally connected](open-sets-meet-locally-connected.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is extremally disconnected and is not locally connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is extremally disconnected and is weakly contractible.
* [The comb space](../spaces/comb-space/index.md) is not locally connected and is weakly contractible.
