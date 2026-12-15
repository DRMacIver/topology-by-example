---
name: A space that is semilocally contractible and sequentially discrete is fully T₄
kind: implication
hypotheses:
- semilocally-contractible
- sequentially-discrete
conclusion: fully-t4
status: lean
lean: TopologyByExample.ForbiddenTriples.T304
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T304 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is fully T₄](../properties/fully-t4.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is fully T₄](discrete-implies-fully-t4.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is not fully T₄ and is semilocally contractible.
* [The club fan](../spaces/club-fan/index.md) is not fully T₄ and is sequentially discrete.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
