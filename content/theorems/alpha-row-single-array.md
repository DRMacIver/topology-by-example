---
name: 'A nonmeagre proper cofinite row ideal when $\mathfrak p=\mathfrak b=\mathrm{non}(\mathcal M)$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, almost-discrete, countable, t2, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.nonmeagre_proper_display
---
## Statement

Suppose $\mathfrak p=\mathfrak b=\mathrm{non}(\mathcal M)$.
Here $\mathfrak p$ is the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md),
$\mathfrak b$ the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathrm{non}(\mathcal M)$ the [uniformity number of category](../axioms/meagre-uniformity-aleph-one.md).

A countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with a single nonisolated point has a disjoint
[converging array](alpha-triple-tests.md) there with nonmeagre
proper cofinite row ideal and both other row ideals full.

## Proof

Take a nonmeagre family of $\mathrm{non}(\mathcal M)$ binary
sequences. To see that this is possible, start with such a family
of functions in Baire space. Record whether each coordinate is
zero. This defines a continuous open surjection onto Cantor space,
so the preimage of any meagre set is meagre.

Fix a [free ultrafilter](../glossary/filter-and-ultrafilter.md).
For each coded set choose either it or its complement, whichever
is outside the ultrafilter. The chosen family $\mathcal I$ is
nonmeagre because together with its image under the bit-flip
homeomorphism it covers the original family.

The dual ideal is proper and [closed below $\mathfrak b$](alpha-row-pseudo-intersections.md)
by $\mathfrak p=\mathfrak b$. Thus the hull of $\mathcal I$ misses
$\mathbb N$. Apply [simultaneous prescription](alpha-row-prescribe.md)
with $\mathcal I$ positive and $\mathbb N$ the sole negative
request. The resulting cofinite ideal contains a nonmeagre family
and is proper. $\blacksquare$

This [separates two implications](alpha-row-cohen-display.md)
in the Cohen model.
