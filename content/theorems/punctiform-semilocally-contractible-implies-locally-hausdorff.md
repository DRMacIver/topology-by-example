---
name: A space that is punctiform and semilocally contractible is locally Hausdorff
kind: implication
hypotheses:
- punctiform
- semilocally-contractible
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T584
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T584 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is locally Hausdorff](t2-implies-locally-hausdorff.md). $\blacksquare$

## Examples

* [The join of the cofinite and left ray topologies on $\omega_1$](../spaces/cofinite-left-ray-omega-one/index.md) is not locally Hausdorff and is punctiform.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally Hausdorff and is semilocally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is semilocally contractible.
