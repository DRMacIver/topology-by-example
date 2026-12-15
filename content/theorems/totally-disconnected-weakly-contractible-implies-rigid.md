---
name: A space that is totally disconnected and weakly contractible is rigid
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: rigid
status: lean
lean: TopologyByExample.ForbiddenTriples.T245
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T245 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is rigid](../properties/rigid.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is rigid](subsingleton-implies-rigid.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not rigid and is totally disconnected.
* [The real line](../spaces/real-line/index.md) is not rigid and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
