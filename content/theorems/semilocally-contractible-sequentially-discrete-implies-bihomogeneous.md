---
name: A space that is semilocally contractible and sequentially discrete is bihomogeneous
kind: implication
hypotheses:
- semilocally-contractible
- sequentially-discrete
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T438
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T438 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is bihomogeneous](../properties/bihomogeneous.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md).

Thus $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not bihomogeneous and is semilocally contractible.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not bihomogeneous and is sequentially discrete.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
