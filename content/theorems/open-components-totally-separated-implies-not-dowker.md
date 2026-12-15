---
name: A space that has open components and is totally separated is not a Dowker space
kind: implication
hypotheses:
- open-components
- totally-separated
conclusion: ~dowker
status: lean
lean: TopologyByExample.ForbiddenTriples.T870
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T870 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is not a Dowker space](../properties/dowker.md).

## Proof

$X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is fully T₄](discrete-implies-fully-t4.md). It follows that $X$ [is countably paracompact](fully-t4-implies-countably-paracompact.md).

Thus $X$ [is not a Dowker space](dowker-implies-not-countably-paracompact.md). $\blacksquare$

## Examples

* [The complete arc space over Rudin’s Dowker space](../spaces/rudin-arc-space/index.md) is a Dowker space and has open components.
* [Balogh’s Dowker space](../spaces/balogh-dowker/index.md) is a Dowker space and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open components and is totally separated.
