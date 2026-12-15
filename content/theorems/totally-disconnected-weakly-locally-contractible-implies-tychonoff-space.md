---
name: A space that is totally disconnected and weakly locally contractible is Tychonoff
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: tychonoff-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T171
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T171 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is Tychonoff](../properties/tychonoff-space.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is completely metrizable](discrete-implies-completely-metrizable.md), and [is Čech complete](completely-metrizable-implies-cech-complete.md).

Thus $X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is totally disconnected and is not Tychonoff.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not Tychonoff and is weakly locally contractible.
