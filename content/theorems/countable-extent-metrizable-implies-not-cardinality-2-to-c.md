---
name: A space that has countable extent and is metrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- countable-extent
- metrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T520
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T520 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has countable extent](../properties/countable-extent.md) and [is metrizable](../properties/metrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is Hausdorff](metrizable-implies-t2.md), [is monotonically normal](metrizable-implies-monotonically-normal.md), and [is T₁](monotonically-normal-implies-t1.md). It follows that $X$ [is perfectly normal](metrizable-implies-perfectly-normal.md), [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md), and [has countable spread](countable-extent-t1-gdelta-space-implies-countable-spread.md).

It follows that $X$ [satisfies the countable chain condition](countable-spread-implies-countable-chain-condition.md), [is first countable](metrizable-implies-first-countable.md), and [has cardinality at most $\mathfrak{c}$](first-countable-ccc-hausdorff-cardinality.md). It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) has cardinality equal to $2^{\mathfrak c}$ and has countable extent.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is metrizable.
* [The circle](../spaces/circle/index.md) has countable extent and is metrizable.
