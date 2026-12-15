---
name: A space that is semilocally contractible and sequentially discrete is strongly locally homogeneous
kind: implication
hypotheses:
- semilocally-contractible
- sequentially-discrete
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T443
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T443 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is strongly locally homogeneous](discrete-implies-slh.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
* [The unit interval](../spaces/unit-interval/index.md) is semilocally contractible and is not strongly locally homogeneous.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is sequentially discrete and is not strongly locally homogeneous.
