---
name: A space that is sequentially discrete and weakly contractible is rigid
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: rigid
status: lean
lean: TopologyByExample.ForbiddenTriples.T111
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T111 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is rigid](../properties/rigid.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is rigid](subsingleton-implies-rigid.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not rigid and is sequentially discrete.
* [The real line](../spaces/real-line/index.md) is not rigid and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
