---
name: A space that is sequentially discrete and weakly locally contractible is developable
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-contractible
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T281
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T281 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md) and [is metrizable](discrete-implies-metrizable.md).

Thus $X$ [is developable](metrizable-implies-developable.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not developable and is sequentially discrete.
* [The finite-support power of the fork](../spaces/fork-power/index.md) is not developable and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally contractible.
