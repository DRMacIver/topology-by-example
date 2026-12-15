---
name: A space that is $LC$ and totally path disconnected is metacompact
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T469
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T469 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is metacompact](../properties/metacompact.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is paracompact](cw-complex-implies-paracompact.md).

Thus $X$ [is metacompact](paracompact-implies-metacompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is $LC$ and is not metacompact.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not metacompact and is totally path disconnected.
