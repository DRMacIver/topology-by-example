---
name: A space that is totally disconnected and weakly locally contractible has countable tightness
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ForbiddenTriples.T109
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T109 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [has countable tightness](../properties/countable-tightness.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is sequential](cw-complex-implies-sequential.md).

Thus $X$ [has countable tightness](sequential-implies-countable-tightness.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) does not have countable tightness and is totally disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) does not have countable tightness and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
