---
name: A space that is punctiform and weakly locally simply connected is countably paracompact
kind: implication
hypotheses:
- punctiform
- weakly-locally-simply-connected
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T420
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T420 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is countably paracompact](../properties/countably-paracompact.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md).

Thus $X$ [is countably paracompact](fully-t4-implies-countably-paracompact.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not countably paracompact and is punctiform.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is not countably paracompact and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly locally simply connected.
