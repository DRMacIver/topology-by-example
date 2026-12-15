---
name: A space that is semilocally contractible and totally disconnected is regular Hausdorff
kind: implication
hypotheses:
- semilocally-contractible
- totally-disconnected
conclusion: regular-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T491
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T491 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is regular Hausdorff](../properties/regular-hausdorff.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md), [is regular](metrizable-implies-regular.md), and [is a CW-complex](discrete-implies-cw-complex.md).

It follows that $X$ [is Hausdorff](cw-complex-implies-t2.md). Thus $X$ [is regular Hausdorff](conditions-imply-regular-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not regular Hausdorff and is semilocally contractible.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not regular Hausdorff and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally disconnected.
