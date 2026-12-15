---
name: A space that is totally path disconnected and weakly locally contractible is $\alpha_{3}$
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: alpha-3
status: lean
lean: TopologyByExample.ForbiddenTriples.T522
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T522 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is $\alpha_{3}$](../properties/alpha-3.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is $\alpha_{1}$](first-countable-implies-alpha-1.md), and [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). It follows that $X$ [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md).

Thus $X$ [is $\alpha_{3}$](alpha-2-implies-alpha-3.md). $\blacksquare$

## Examples

* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{3}$ and is totally path disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{3}$ and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
