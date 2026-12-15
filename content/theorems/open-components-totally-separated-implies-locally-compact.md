---
name: A space that has open components and is totally separated is locally compact
kind: implication
hypotheses:
- open-components
- totally-separated
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T869
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T869 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is perfectly normal](cw-complex-implies-perfectly-normal.md), [is linearly orderable](discrete-implies-linearly-orderable.md), and [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md).

It follows that $X$ [is a P-space](discrete-implies-p-space.md). Thus $X$ [is locally compact](first-countable-p-space-implies-locally-compact.md). $\blacksquare$

## Examples

* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is not locally compact and has open components.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally compact and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open components and is totally separated.
