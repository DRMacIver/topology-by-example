---
name: Density of finite-dimensional R₀ spaces with open orbits under the ccc
kind: implication
hypotheses: [r0, finite-dimensional, open-orbits, countable-pi-character, countable-chain-condition]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.OrbitIntersections.dimension_open_ccc
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md).
If $X$ has [open homeomorphism orbits](../properties/open-orbits.md),
it has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

The orbits are disjoint nonempty open sets, so there are at most
countably many of them. Choose one representative from each class
of topologically indistinguishable points. The
[argument for a single orbit](r0-finite-dimensional-finite-orbits-pi-ccc-density.md)
bounds the number of these representatives in each orbit by
$\mathfrak c$. Their union is dense and has size at most
$\aleph_0\mathfrak c=\mathfrak c$. $\blacksquare$
