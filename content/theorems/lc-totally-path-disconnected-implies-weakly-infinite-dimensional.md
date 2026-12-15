---
name: A space that is $LC$ and totally path disconnected is weakly infinite-dimensional
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T564
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T564 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is a P-space](discrete-implies-p-space.md).

It follows that $X$ [has dimension at most one](normal-p-space-implies-dim-at-most-one.md) and [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). Thus $X$ [is weakly infinite-dimensional](normal-finite-dimensional-implies-weakly-infinite-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not weakly infinite-dimensional.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is totally path disconnected and is not weakly infinite-dimensional.
