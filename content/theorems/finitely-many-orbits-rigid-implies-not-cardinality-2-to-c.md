---
name: A space that has finitely many homeomorphism orbits and is rigid does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- finitely-many-orbits
- rigid
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T407
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T407 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) and [is rigid](../properties/rigid.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is finite](finitely-many-orbits-rigid-implies-finite.md), [is second countable](finite-implies-second-countable.md), and [is T₀](rigid-implies-t0.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](second-countable-t0-implies-cardinality-at-most-c.md) and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and has finitely many homeomorphism orbits.
* [The rigid ultrafilter tree of cardinality $2^{\mathfrak c}$](../spaces/large-rigid-tree-2-to-c/index.md) has cardinality equal to $2^{\mathfrak c}$ and is rigid.
* [The empty space](../spaces/empty-space/index.md) has finitely many homeomorphism orbits and is rigid.
