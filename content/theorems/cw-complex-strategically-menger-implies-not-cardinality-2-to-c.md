---
name: A space that is a CW-complex and strategically Menger does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- cw-complex
- strategically-menger
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T454
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T454 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is strategically Menger](../properties/strategically-menger.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is sequential](cw-complex-implies-sequential.md), and [is Menger](strategically-menger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [has countable extent](lindelof-implies-countable-extent.md), and [is separable](cw-complex-countable-extent-implies-separable.md).

It follows that $X$ [is T₁](t2-implies-t1.md), [is paracompact](cw-complex-implies-paracompact.md), and [is normal](paracompact-t2-implies-normal.md). It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [has weight at most $\mathfrak{c}$](separable-regular-implies-weight-at-most-c.md).

It follows that $X$ [has cardinality at most $\mathfrak{c}$](t2-sequential-weight-at-most-c-implies-cardinality-at-most-c.md) and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [Discrete power set of the reals](../spaces/discrete-power-set-reals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a CW-complex.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is strategically Menger.
* [The circle](../spaces/circle/index.md) is a CW-complex and is strategically Menger.
