---
name: Sierpiński's characterisation of the rational numbers
kind: characterisation
hypotheses: [countable, metrizable, ~has-isolated-point, ~empty-space-property]
spaces: [rationals]
status: lean
lean: TopologyByExample.Characterisations.sierpinski_rationals
---
## Statement

Every nonempty [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with [no isolated points](../properties/has-isolated-point.md) is homeomorphic to the [rational numbers](../spaces/rationals/index.md).

## Proof

Every countable metrizable space is zero-dimensional and admits a countable clopen basis of arbitrarily small diameter. Using a back-and-forth construction between the given space $X$ and $\mathbb{Q}$, one builds a tree of finite partitions into nonempty clopen sets of vanishing diameter (possible because neither space has isolated points, so every nonempty clopen set splits into arbitrarily many nonempty clopen pieces of arbitrarily small diameter). Matching corresponding clopen pieces across all levels induces a bijection between $X$ and $\mathbb{Q}$ that preserves basic clopen sets in both directions, hence a homeomorphism $X \cong \mathbb{Q}$. $\blacksquare$
