---
name: A space that has density at most continuum and is ultrametrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- density-at-most-c
- ultrametrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T517
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T517 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has density at most continuum](../properties/density-at-most-c.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is metrizable](ultrametrizable-implies-metrizable.md), [is Hausdorff](metrizable-implies-t2.md), and [is first countable](metrizable-implies-first-countable.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](t2-first-countable-density-at-most-c-implies-cardinality-at-most-c.md) and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) has cardinality equal to $2^{\mathfrak c}$ and has density at most continuum.
* [Discrete power set of the reals](../spaces/discrete-power-set-reals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is ultrametrizable.
* [The Cantor set](../spaces/cantor-set/index.md) has density at most continuum and is ultrametrizable.
