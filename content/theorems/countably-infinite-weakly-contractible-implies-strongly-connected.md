---
name: A space that is countably infinite and weakly contractible is strongly connected
kind: implication
hypotheses:
- countably-infinite
- weakly-contractible
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T468
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T468 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is countably infinite](../properties/countably-infinite.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is countable](countably-infinite-implies-countable.md). It follows that $X$ [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md).

Thus $X$ [is strongly connected](connected-less-than-continuum-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is countably infinite and is not strongly connected.
* [Integer broom](../spaces/integer-broom/index.md) is countably infinite and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not strongly connected and is weakly contractible.
