---
name: A space that is totally separated and weakly contractible is degenerate
kind: implication
hypotheses:
- totally-separated
- weakly-contractible
conclusion: ~nondegenerate
status: lean
lean: TopologyByExample.ForbiddenTriples.T197
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T197 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally separated](../properties/totally-separated.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is degenerate](../properties/nondegenerate.md).

## Proof

$X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [is degenerate](nondegenerate-implies-not-subsingleton.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is nondegenerate and is totally separated.
* [The real line](../spaces/real-line/index.md) is nondegenerate and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally separated and is weakly contractible.
