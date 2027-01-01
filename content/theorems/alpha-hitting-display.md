---
name: 'A test on individual arrays for small hitting subfamilies of nonmeagre families'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.nonmeagre_iff_display
---
## Statement

Suppose the [bounding number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak b=\mathfrak c$. We view families of subsets of $\mathbb N$ in Cantor
space via their characteristic functions. The following are equivalent.

1. Every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
   family of subsets of $\mathbb N$ has a
   [hitting subfamily](alpha-hitting-comparison.md) of size below
   $\mathfrak b$.
2. In every countable Hausdorff [almost discrete](../properties/almost-discrete.md)
   [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
   exactly one nonisolated point, consider any triple
   $(B,\mathcal P(\mathbb N),\mathcal P(\mathbb N))$
   [displayed](alpha-triple-tests.md) at that point.
   If $B$ is nonmeagre then $B=\mathcal P(\mathbb N)$.

## Proof

*From families to arrays.* Assume the first assertion. The
[cofinite ideal](alpha-triple-tails.md) of any converging array
is [closed below $\mathfrak b$](alpha-row-closure.md), so if
nonmeagre it is full by the [closed family criterion](alpha-hitting-closed.md).
This direction works even for overlapping rows in an arbitrary
space, with no condition on the other ideals or on $\mathfrak c$.

*From arrays to families.* By the same criterion it suffices to
show that every nonmeagre family $B$ closed below $\mathfrak b$
is full. Closure gives the ideal laws. In fact the double
orthogonal of the empty family gives the finite sets, and that
of any pair contains every subset of their union.

Since $\mathfrak b=\mathfrak c$, the
[classification of triples](alpha-triple-bounding.md) provides
a space as in the second assertion displaying
$(B,\mathcal P(\mathbb N),\mathcal P(\mathbb N))$. Applying
that assertion proves fullness. $\blacksquare$

The same small hitting hypothesis also gives a
[pointwise implication between $\alpha$-properties](alpha-hitting-half.md).

The [Cohen model](alpha-row-cohen-display.md) separates the second
condition from the implication on all spaces.
