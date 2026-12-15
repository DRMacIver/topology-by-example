---
name: A space that is completely metrizable and has density at most continuum does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- completely-metrizable
- density-at-most-c
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T051
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is completely metrizable](../properties/completely-metrizable.md) and [has density at most continuum](../properties/density-at-most-c.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is metrizable](completely-metrizable-implies-metrizable.md), [is Hausdorff](metrizable-implies-t2.md), and [is first countable](metrizable-implies-first-countable.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](t2-first-countable-density-at-most-c-implies-cardinality-at-most-c.md) and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is completely metrizable.
* [Novak's space](../spaces/novak-space/index.md) has cardinality equal to $2^{\mathfrak c}$ and has density at most continuum.
* [The circle](../spaces/circle/index.md) is completely metrizable and has density at most continuum.
