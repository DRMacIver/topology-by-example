---
name: A space that is $LC$ and totally path disconnected is strongly collectionwise normal
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T282
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T282 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md).

Thus $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not strongly collectionwise normal.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not strongly collectionwise normal and is totally path disconnected.
