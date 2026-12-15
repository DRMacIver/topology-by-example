---
name: A space that has open path components and is sequentially discrete is not a Dowker space
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: ~dowker
status: lean
lean: TopologyByExample.ForbiddenTriples.T352
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T352 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is not a Dowker space](../properties/dowker.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is fully T₄](discrete-implies-fully-t4.md). It follows that $X$ [is countably paracompact](fully-t4-implies-countably-paracompact.md).

Thus $X$ [is not a Dowker space](dowker-implies-not-countably-paracompact.md). $\blacksquare$

## Examples

* [The complete arc space over Rudin’s Dowker space](../spaces/rudin-arc-space/index.md) is a Dowker space and has open path components.
* [Rudin’s Dowker space](../spaces/rudin-dowker-space/index.md) is a Dowker space and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
