---
name: A space that has open path components and is totally separated is $\alpha_{3}$
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: alpha-3
status: lean
lean: TopologyByExample.ForbiddenTriples.T189
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T189 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is $\alpha_{3}$](../properties/alpha-3.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is $\alpha_{1}$](first-countable-implies-alpha-1.md), and [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). It follows that $X$ [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md).

Thus $X$ [is $\alpha_{3}$](alpha-2-implies-alpha-3.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{3}$ and has open path components.
* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{3}$ and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
