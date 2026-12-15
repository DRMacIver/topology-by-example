---
name: A space that is totally path disconnected and weakly locally contractible is $k_2$-Hausdorff
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T439
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T439 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is $k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is Hausdorff](cw-complex-implies-t2.md), and [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md).

Thus $X$ [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not $k_2$-Hausdorff and is totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not $k_2$-Hausdorff and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
