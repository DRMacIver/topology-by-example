---
name: A space that is semilocally contractible and sequentially discrete is locally relatively compact
kind: implication
hypotheses:
- semilocally-contractible
- sequentially-discrete
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T333
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T333 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md), [is regular](metrizable-implies-regular.md), and [is weakly locally compact](discrete-implies-weakly-locally-compact.md).

Thus $X$ [is locally relatively compact](regular-weakly-locally-compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [The finite-support power of the fork](../spaces/fork-power/index.md) is not locally relatively compact and is semilocally contractible.
* [The club fan](../spaces/club-fan/index.md) is not locally relatively compact and is sequentially discrete.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
