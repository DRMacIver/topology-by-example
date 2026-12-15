---
name: A space that is semilocally contractible and totally disconnected is $\alpha_{2}$
kind: implication
hypotheses:
- semilocally-contractible
- totally-disconnected
conclusion: alpha-2
status: lean
lean: TopologyByExample.ForbiddenTriples.T523
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T523 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is $\alpha_{2}$](../properties/alpha-2.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is $\alpha_{1}$](first-countable-implies-alpha-1.md), and [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). Thus $X$ [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{2}$ and is semilocally contractible.
* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{2}$ and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally disconnected.
