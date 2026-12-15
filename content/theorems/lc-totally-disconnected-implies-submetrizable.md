---
name: A space that is $LC$ and totally disconnected is submetrizable
kind: implication
hypotheses:
- lc
- totally-disconnected
conclusion: submetrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T638
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T638 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is submetrizable](../properties/submetrizable.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md) and [is metrizable](discrete-implies-metrizable.md).

Thus $X$ [is submetrizable](metrizable-implies-submetrizable.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not submetrizable.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not submetrizable and is totally disconnected.
