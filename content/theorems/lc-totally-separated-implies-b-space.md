---
name: A space that is $LC$ and totally separated is a $B$-space
kind: implication
hypotheses:
- lc
- totally-separated
conclusion: b-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T317
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T317 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is a $B$-space](../properties/b-space.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is locally connected](discrete-implies-locally-connected.md).

It follows that $X$ [is zero-dimensional](discrete-implies-zero-dimensional.md) and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). Thus $X$ [is a $B$-space](alexandrov-implies-b-space.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not a $B$-space and is $LC$.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not a $B$-space and is totally separated.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally separated.
