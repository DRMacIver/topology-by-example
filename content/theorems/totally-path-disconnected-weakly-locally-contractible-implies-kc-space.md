---
name: A space that is totally path disconnected and weakly locally contractible is KC
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: kc-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T444
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T444 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is KC](../properties/kc-space.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is KC](t2-implies-kc.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not KC and is totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not KC and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
