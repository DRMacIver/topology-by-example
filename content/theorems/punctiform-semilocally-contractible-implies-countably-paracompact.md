---
name: A space that is punctiform and semilocally contractible is countably paracompact
kind: implication
hypotheses:
- punctiform
- semilocally-contractible
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T259
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T259 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is countably paracompact](../properties/countably-paracompact.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md).

Thus $X$ [is countably paracompact](fully-t4-implies-countably-paracompact.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not countably paracompact and is punctiform.
* [The countable nested interval model](../spaces/nested-interval/index.md) is not countably paracompact and is semilocally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is semilocally contractible.
