---
name: A space that is $LC$ and totally path disconnected is locally metrizable
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T312
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T312 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is locally metrizable](../properties/locally-metrizable.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md).

Thus $X$ [is locally metrizable](metrizable-implies-locally-metrizable.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally metrizable.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The club fan](../spaces/club-fan/index.md) is not locally metrizable and is totally path disconnected.
