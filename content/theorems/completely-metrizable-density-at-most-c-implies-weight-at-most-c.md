---
name: A space that is completely metrizable and has density at most continuum has weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- completely-metrizable
- density-at-most-c
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T104
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T104 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is completely metrizable](../properties/completely-metrizable.md) and [has density at most continuum](../properties/density-at-most-c.md), then $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

$X$ [is metrizable](completely-metrizable-implies-metrizable.md), [is first countable](metrizable-implies-first-countable.md), and [is Hausdorff](metrizable-implies-t2.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](t2-first-countable-density-at-most-c-implies-cardinality-at-most-c.md).

Thus $X$ [has weight at most $\mathfrak{c}$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is completely metrizable and has density at most continuum.
* [The $\ell^1$ space on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$](../spaces/l1-supercontinuum/index.md) is completely metrizable and does not have weight at most $\mathfrak{c}$.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) has density at most continuum and does not have weight at most $\mathfrak{c}$.
