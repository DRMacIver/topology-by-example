---
name: A space that is semilocally contractible and totally path disconnected is semi-Hausdorff
kind: implication
hypotheses:
- semilocally-contractible
- totally-path-disconnected
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T603
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T603 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is semi-Hausdorff](t2-implies-semi-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not semi-Hausdorff and is semilocally contractible.
* [The coherent row fan](../spaces/coherent-fan/index.md) is not semi-Hausdorff and is totally path disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally path disconnected.
