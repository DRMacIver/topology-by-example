---
name: A space that is semilocally contractible and totally path disconnected is $\alpha_{4}$
kind: implication
hypotheses:
- semilocally-contractible
- totally-path-disconnected
conclusion: alpha-4
status: lean
lean: TopologyByExample.ForbiddenTriples.T521
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T521 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is $\alpha_{4}$](../properties/alpha-4.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is perfectly normal](cw-complex-implies-perfectly-normal.md), [is linearly orderable](discrete-implies-linearly-orderable.md), and [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md).

It follows that $X$ [is $\alpha_{1}$](first-countable-implies-alpha-1.md), [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md), and [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md). It follows that $X$ [is $\alpha_{3}$](alpha-2-implies-alpha-3.md).

Thus $X$ [is $\alpha_{4}$](alpha-3-implies-alpha-4.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{4}$ and is semilocally contractible.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{4}$ and is totally path disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally path disconnected.
