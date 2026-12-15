---
name: A space that has a countable network and is totally disconnected has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- countable-network
- totally-disconnected
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T700
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T700 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has a countable network](../properties/countable-network.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

$X$ [is sober](totally-disconnected-implies-sober.md) and [is T₀](sober-implies-t0.md). Thus $X$ [has cardinality at most $\mathfrak{c}$](countable-network-t0-implies-cardinality-at-most-c.md). $\blacksquare$

## Examples

* [Indiscrete double power set of the reals](../spaces/indiscrete-supercontinuum/index.md) does not have cardinality at most $\mathfrak{c}$ and has a countable network.
* [Novak's space](../spaces/novak-space/index.md) does not have cardinality at most $\mathfrak{c}$ and is totally disconnected.
* [The space of rational numbers](../spaces/rationals/index.md) has a countable network and is totally disconnected.
