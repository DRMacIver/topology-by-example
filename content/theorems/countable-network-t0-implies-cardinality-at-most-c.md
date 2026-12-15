---
name: A space that has a countable network and is T₀ has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- countable-network
- t0
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c10_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has a countable network](../properties/countable-network.md) and [is T₀](../properties/t0.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Let $\mathcal{N}$ be a countable network. Send $x\in X$ to the
subfamily $\{N\in\mathcal{N}:x\in N\}$. For any two distinct points,
some open set contains exactly one of them by T₀. A network member
containing that point and contained in the open set also distinguishes
the two points. Thus the map is injective and
$|X|\le 2^{|\mathcal{N}|}\le 2^{\aleph_0}=\mathfrak{c}$. $\blacksquare$

## Examples

* [Indiscrete double power set of the reals](../spaces/indiscrete-supercontinuum/index.md) does not have cardinality at most $\mathfrak{c}$ and has a countable network.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) does not have cardinality at most $\mathfrak{c}$ and is T₀.
* [The circle](../spaces/circle/index.md) has a countable network and is T₀.
