---
name: A space that has open path components and is punctiform is regular Hausdorff
kind: implication
hypotheses:
- open-path-components
- punctiform
conclusion: regular-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T875
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T875 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is punctiform](../properties/punctiform.md), then $X$ [is regular Hausdorff](../properties/regular-hausdorff.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is metrizable](discrete-implies-metrizable.md). It follows that $X$ [is regular](metrizable-implies-regular.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is regular Hausdorff](conditions-imply-regular-hausdorff.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is punctiform.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has open path components and is not regular Hausdorff.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is punctiform and is not regular Hausdorff.
