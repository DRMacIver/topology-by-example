---
name: A space that is $LC$ and totally path disconnected is locally countable
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: locally-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T339
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T339 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is locally countable](../properties/locally-countable.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is locally finite](discrete-implies-locally-finite.md).

Thus $X$ [is locally countable](locally-finite-implies-locally-countable.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is $LC$ and is not locally countable.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The Cantor set](../spaces/cantor-set/index.md) is not locally countable and is totally path disconnected.
