---
name: A space that is almost discrete and sequentially discrete is not semilocally contractible
kind: implication
hypotheses:
- almost-discrete
- sequentially-discrete
conclusion: ~semilocally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T800
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T800 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is not semilocally contractible](../properties/semilocally-contractible.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is not discrete](almost-discrete-implies-not-discrete.md), and [does not have open path components](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is not semilocally contractible](semilocally-contractible-implies-open-path-components.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is semilocally contractible.
* [Appert space](../spaces/appert-space/index.md) is almost discrete and is sequentially discrete.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
