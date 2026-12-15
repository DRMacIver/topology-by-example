---
name: A space that is sequentially discrete and weakly locally simply connected is strongly locally homogeneous
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T278
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T278 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is strongly locally homogeneous](discrete-implies-slh.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is sequentially discrete and is not strongly locally homogeneous.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
* [The unit interval](../spaces/unit-interval/index.md) is not strongly locally homogeneous and is weakly locally simply connected.
