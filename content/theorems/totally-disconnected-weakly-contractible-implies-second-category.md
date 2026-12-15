---
name: A space that is totally disconnected and weakly contractible is of second category
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T734
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T734 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). Since $X$ [is nonempty](weakly-contractible-implies-not-empty-space-property.md), it has exactly one point. This point is isolated, so $X$ [is of second category](isolated-point-implies-second-category.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not of second category and is totally disconnected.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not of second category and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
