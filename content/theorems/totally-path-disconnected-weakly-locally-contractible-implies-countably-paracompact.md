---
name: A space that is totally path disconnected and weakly locally contractible is countably paracompact
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T579
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T579 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is countably paracompact](../properties/countably-paracompact.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md).

Thus $X$ [is countably paracompact](fully-t4-implies-countably-paracompact.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not countably paracompact and is totally path disconnected.
* [The countable nested interval model](../spaces/nested-interval/index.md) is not countably paracompact and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
