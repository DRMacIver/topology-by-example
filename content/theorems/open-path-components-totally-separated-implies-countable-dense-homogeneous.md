---
name: A space that has open path components and is totally separated is countable dense homogeneous
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T566
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T566 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [is countable dense homogeneous](discrete-implies-countable-dense-homogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not countable dense homogeneous and has open path components.
* [The space of rational numbers](../spaces/rationals/index.md) is not countable dense homogeneous and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
