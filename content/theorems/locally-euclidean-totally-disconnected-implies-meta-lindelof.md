---
name: A space that is locally Euclidean and totally disconnected is meta-Lindelöf
kind: implication
hypotheses:
- locally-euclidean
- totally-disconnected
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T536
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T536 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md).

It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is paracompact](cw-complex-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md). Thus $X$ [is meta-Lindelöf](metacompact-implies-meta-lindelof.md). $\blacksquare$

## Examples

* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not meta-Lindelöf.
* [The one-point space](../spaces/one-point-space/index.md) is locally Euclidean and is totally disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not meta-Lindelöf and is totally disconnected.
