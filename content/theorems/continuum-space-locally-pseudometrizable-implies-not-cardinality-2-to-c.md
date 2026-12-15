---
name: A space that is a continuum and locally pseudometrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- continuum-space
- locally-pseudometrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T615
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T615 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a continuum](../properties/continuum-space.md) and [is locally pseudometrizable](../properties/locally-pseudometrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is compact](continuum-space-implies-compact.md), [is Hausdorff](continuum-space-implies-t2.md), and [is first countable](locally-pseudometrizable-implies-first-countable.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](arhangelskii-first-countable-compact-t2-cardinality.md) and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a continuum.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is locally pseudometrizable.
* [The circle](../spaces/circle/index.md) is a continuum and is locally pseudometrizable.
