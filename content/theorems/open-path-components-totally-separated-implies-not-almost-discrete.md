---
name: A space that has open path components and is totally separated is not almost discrete
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: ~almost-discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.T703
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T703 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is not almost discrete](../properties/almost-discrete.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [is not almost discrete](almost-discrete-implies-not-discrete.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and has open path components.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
