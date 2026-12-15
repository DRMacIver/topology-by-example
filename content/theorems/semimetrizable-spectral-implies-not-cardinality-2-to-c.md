---
name: A space that is semimetrizable and spectral does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- semimetrizable
- spectral
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T494
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T494 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is semimetrizable](../properties/semimetrizable.md) and [is spectral](../properties/spectral.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is compact](spectral-implies-compact.md), [is first countable](semimetrizable-implies-first-countable.md), and [is symmetrizable](semimetrizable-implies-symmetrizable.md). It follows that $X$ [is T₁](symmetrizable-implies-t1.md), [has cardinality at most $\mathfrak{c}$](compact-first-countable-t1-implies-cardinality-at-most-c.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is semimetrizable.
* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is spectral.
* [The Cantor set](../spaces/cantor-set/index.md) is semimetrizable and is spectral.
