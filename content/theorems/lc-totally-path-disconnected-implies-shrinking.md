---
name: A space that is $LC$ and totally path disconnected is shrinking
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: shrinking
status: lean
lean: TopologyByExample.ForbiddenTriples.T581
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T581 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is shrinking](../properties/shrinking.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is a CW-complex](discrete-implies-cw-complex.md).

It follows that $X$ [is paracompact](cw-complex-implies-paracompact.md). Thus $X$ [is shrinking](normal-paracompact-implies-shrinking.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not shrinking.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not shrinking and is totally path disconnected.
