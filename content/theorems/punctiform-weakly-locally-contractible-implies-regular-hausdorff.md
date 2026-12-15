---
name: A space that is punctiform and weakly locally contractible is regular Hausdorff
kind: implication
hypotheses:
- punctiform
- weakly-locally-contractible
conclusion: regular-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T643
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T643 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is regular Hausdorff](../properties/regular-hausdorff.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](punctiform-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is metrizable](discrete-implies-metrizable.md), and [is regular](metrizable-implies-regular.md).

It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is Hausdorff](cw-complex-implies-t2.md). Thus $X$ [is regular Hausdorff](conditions-imply-regular-hausdorff.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is punctiform and is not regular Hausdorff.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly locally contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not regular Hausdorff and is weakly locally contractible.
