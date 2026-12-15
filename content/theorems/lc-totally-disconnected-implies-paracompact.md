---
name: A space that is $LC$ and totally disconnected is paracompact
kind: implication
hypotheses:
- lc
- totally-disconnected
conclusion: paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T621
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T621 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is paracompact](../properties/paracompact.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md) and [is a CW-complex](discrete-implies-cw-complex.md).

Thus $X$ [is paracompact](cw-complex-implies-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is $LC$ and is not paracompact.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not paracompact and is totally disconnected.
