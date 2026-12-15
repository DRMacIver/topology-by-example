---
name: A space that is semilocally contractible and totally separated is $\alpha_{1.5}$
kind: implication
hypotheses:
- semilocally-contractible
- totally-separated
conclusion: alpha-1-5
status: lean
lean: TopologyByExample.ForbiddenTriples.T358
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T358 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is $\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is perfectly normal](cw-complex-implies-perfectly-normal.md).

It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md), [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), and [is $\alpha_{1}$](first-countable-implies-alpha-1.md). Thus $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{1.5}$ and is semilocally contractible.
* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{1.5}$ and is totally separated.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally separated.
