---
name: A space that has open path components and is totally separated is pseudoradial
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: pseudoradial
status: lean
lean: TopologyByExample.ForbiddenTriples.T541
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T541 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is pseudoradial](../properties/pseudoradial.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is sequential](cw-complex-implies-sequential.md).

Thus $X$ [is pseudoradial](sequential-implies-pseudoradial.md). $\blacksquare$

## Examples

* [The complete arc space over Bing’s Example H](../spaces/bing-h-arc-space/index.md) has open path components and is not pseudoradial.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The continuum power of the discrete naturals](../spaces/naturals-continuum-power/index.md) is not pseudoradial and is totally separated.
