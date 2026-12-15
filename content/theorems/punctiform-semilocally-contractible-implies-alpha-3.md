---
name: A space that is punctiform and semilocally contractible is $\alpha_{3}$
kind: implication
hypotheses:
- punctiform
- semilocally-contractible
conclusion: alpha-3
status: lean
lean: TopologyByExample.ForbiddenTriples.T065
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T065 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is $\alpha_{3}$](../properties/alpha-3.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is $\alpha_{1}$](first-countable-implies-alpha-1.md), and [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). It follows that $X$ [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md).

Thus $X$ [is $\alpha_{3}$](alpha-2-implies-alpha-3.md). $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{3}$ and is punctiform.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{3}$ and is semilocally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is semilocally contractible.
