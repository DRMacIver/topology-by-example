---
name: A space that is $LC$ and totally path disconnected is locally injectively path connected
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T814
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T814 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is locally injectively path connected](discrete-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not locally injectively path connected and is totally path disconnected.
