---
name: A space that has open path components and is sequentially discrete is submetacompact
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: submetacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T373
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T373 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is submetacompact](../properties/submetacompact.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is paracompact](cw-complex-implies-paracompact.md) and [is metacompact](paracompact-implies-metacompact.md).

Thus $X$ [is submetacompact](metacompact-implies-submetacompact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
* [The long ray](../spaces/long-ray/index.md) has open path components and is not submetacompact.
* [Novak's space](../spaces/novak-space/index.md) is sequentially discrete and is not submetacompact.
