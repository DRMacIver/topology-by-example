---
name: A space that has density at most continuum and is ultrametrizable has weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- density-at-most-c
- ultrametrizable
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T236
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T236 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has density at most continuum](../properties/density-at-most-c.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

$X$ [is metrizable](ultrametrizable-implies-metrizable.md), [is first countable](metrizable-implies-first-countable.md), and [is Hausdorff](metrizable-implies-t2.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](t2-first-countable-density-at-most-c-implies-cardinality-at-most-c.md).

Thus $X$ [has weight at most $\mathfrak{c}$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) has density at most continuum and is ultrametrizable.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) has density at most continuum and does not have weight at most $\mathfrak{c}$.
* [Discrete double power set of the reals](../spaces/discrete-supercontinuum/index.md) is ultrametrizable and does not have weight at most $\mathfrak{c}$.
