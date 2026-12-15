---
name: A space that is perfectly normal T₁ and spectral does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- perfectly-normal-t1
- spectral
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T837
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T837 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is perfectly normal T₁](../properties/perfectly-normal-t1.md) and [is spectral](../properties/spectral.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is compact](spectral-implies-compact.md), [is T₁](perfectly-normal-t1-implies-t1.md), and [is sober](spectral-implies-sober.md). It follows that $X$ [is well-filtered](sober-implies-well-filtered.md), [is coherent](spectral-implies-coherent.md), and [has a basis of compact open sets](spectral-implies-compact-open-basis.md).

It follows that $X$ [is locally compact](compact-open-basis-implies-locally-compact.md), [is Hausdorff](t1-well-filtered-coherent-locally-compact-implies-t2.md), and [is countably compact](compact-implies-countably-compact.md). It follows that $X$ [is perfectly normal](perfectly-normal-t1-implies-perfectly-normal.md), [is first countable](countably-compact-perfectly-normal-implies-first-countable.md), and [has cardinality at most $\mathfrak{c}$](arhangelskii-first-countable-compact-t2-cardinality.md).

It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is perfectly normal T₁.
* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is spectral.
* [The Cantor set](../spaces/cantor-set/index.md) is perfectly normal T₁ and is spectral.
