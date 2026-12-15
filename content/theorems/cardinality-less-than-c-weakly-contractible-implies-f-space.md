---
name: A space that has cardinality less than $\mathfrak{c}$ and is weakly contractible is an F-space
kind: implication
hypotheses:
- cardinality-less-than-c
- weakly-contractible
conclusion: f-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T606
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T606 _ _ h1 hn h2)
---
## Statement

If a space $X$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is an F-space](../properties/f-space.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is strongly connected](connected-less-than-continuum-implies-strongly-connected.md). Thus $X$ [is an F-space](strongly-connected-implies-f-space.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) has cardinality less than $\mathfrak{c}$ and is not an F-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has cardinality less than $\mathfrak{c}$ and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not an F-space and is weakly contractible.
