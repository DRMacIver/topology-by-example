---
name: A space that is Menger and submetrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- menger
- submetrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T450
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T450 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is Menger](../properties/menger.md) and [is submetrizable](../properties/submetrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is Lindelöf](menger-implies-lindelof.md), [has a separable metrizable compression](submetrizable-lindelof-implies-separable-compression.md), and [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md). It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is Menger.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is submetrizable.
* [The circle](../spaces/circle/index.md) is Menger and is submetrizable.
