---
name: A space that is biconnected and ultrametrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- biconnected
- ultrametrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T726
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T726 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is connected](biconnected-implies-connected.md), [is ultranormal](ultrametrizable-implies-ultranormal.md), and [is normal](ultranormal-implies-normal.md). It follows that $X$ [is metrizable](ultrametrizable-implies-metrizable.md), [is perfectly normal](metrizable-implies-perfectly-normal.md), and [is R₀](perfectly-normal-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), [is monotonically normal](metrizable-implies-monotonically-normal.md), and [is T₁](monotonically-normal-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md) and [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has cardinality less than $2^{\mathfrak c}$.

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) is biconnected and has cardinality equal to $2^{\mathfrak c}$.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is ultrametrizable.
* [Discrete power set of the reals](../spaces/discrete-power-set-reals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is ultrametrizable.
