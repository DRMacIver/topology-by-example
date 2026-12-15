---
name: A space that has open path components and is totally path disconnected is $\alpha_{3}$
kind: implication
hypotheses:
- open-path-components
- totally-path-disconnected
conclusion: alpha-3
status: lean
lean: TopologyByExample.ForbiddenTriples.T776
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T776 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is $\alpha_{3}$](../properties/alpha-3.md).

## Proof

$X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is perfectly normal](cw-complex-implies-perfectly-normal.md). It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md), [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), and [is $\alpha_{1}$](first-countable-implies-alpha-1.md).

It follows that $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md) and [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md). Thus $X$ [is $\alpha_{3}$](alpha-2-implies-alpha-3.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{3}$ and has open path components.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{3}$ and is totally path disconnected.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally path disconnected.
