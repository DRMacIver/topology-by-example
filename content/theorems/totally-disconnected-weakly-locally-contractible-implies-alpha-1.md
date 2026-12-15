---
name: A space that is totally disconnected and weakly locally contractible is $\alpha_{1}$
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: alpha-1
status: lean
lean: TopologyByExample.ForbiddenTriples.T067
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T067 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is $\alpha_{1}$](../properties/alpha-1.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is perfectly normal](cw-complex-implies-perfectly-normal.md).

It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md) and [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md). Thus $X$ [is $\alpha_{1}$](first-countable-implies-alpha-1.md). $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{1}$ and is totally disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{1}$ and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
