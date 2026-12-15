---
name: A space that is totally path disconnected and weakly locally contractible is quasi-sober
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T370
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T370 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is quasi-sober](../properties/quasi-sober.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is locally finite](discrete-implies-locally-finite.md).

Thus $X$ [is quasi-sober](locally-finite-implies-quasi-sober.md). $\blacksquare$

## Examples

* [The coherent row fan](../spaces/coherent-fan/index.md) is not quasi-sober and is totally path disconnected.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not quasi-sober and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
