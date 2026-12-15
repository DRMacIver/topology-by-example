---
name: A space that is sequentially discrete and weakly locally simply connected is bihomogeneous
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T273
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T273 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is bihomogeneous](../properties/bihomogeneous.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md).

Thus $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not bihomogeneous and is sequentially discrete.
* [The unit interval](../spaces/unit-interval/index.md) is not bihomogeneous and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
