---
name: A space that has open path components and is totally separated is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T679
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T679 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [is a D-space in the sense of van Douwen](discrete-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has open path components and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is totally separated and is not a D-space in the sense of van Douwen.
