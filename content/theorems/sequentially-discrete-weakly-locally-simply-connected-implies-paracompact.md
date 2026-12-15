---
name: A space that is sequentially discrete and weakly locally simply connected is paracompact
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T466
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T466 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is paracompact](../properties/paracompact.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md).

Thus $X$ [is paracompact](cw-complex-implies-paracompact.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not paracompact and is sequentially discrete.
* [The long ray](../spaces/long-ray/index.md) is not paracompact and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
