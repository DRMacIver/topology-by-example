---
name: A space that is totally disconnected and weakly locally contractible is a GO-space
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: go-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T267
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T267 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is a GO-space](../properties/go-space.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md) and [is linearly orderable](discrete-implies-linearly-orderable.md).

Thus $X$ [is a GO-space](linearly-orderable-implies-go-space.md). $\blacksquare$

## Examples

* [The cross fan](../spaces/cross-fan/index.md) is not a GO-space and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a GO-space and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
