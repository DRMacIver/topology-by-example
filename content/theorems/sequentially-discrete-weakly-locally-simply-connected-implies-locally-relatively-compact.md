---
name: A space that is sequentially discrete and weakly locally simply connected is locally relatively compact
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T493
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T493 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md), [is regular](metrizable-implies-regular.md), and [is weakly locally compact](discrete-implies-weakly-locally-compact.md).

Thus $X$ [is locally relatively compact](regular-weakly-locally-compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not locally relatively compact and is sequentially discrete.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is not locally relatively compact and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
