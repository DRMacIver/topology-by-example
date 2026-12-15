---
name: A space that is totally disconnected and weakly locally contractible is strongly KC
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ForbiddenTriples.T125
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T125 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is strongly KC](../properties/strongly-kc.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is metrizable](discrete-implies-metrizable.md), and [is submetrizable](metrizable-implies-submetrizable.md).

Thus $X$ [is strongly KC](submetrizable-implies-strongly-kc.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not strongly KC and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not strongly KC and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
