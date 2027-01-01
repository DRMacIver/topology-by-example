---
name: 'The Cohen model separates the test on one array from the implication $\alpha_{1.5}\Rightarrow\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, almost-discrete, countable, t2, frechet-urysohn]
axioms: [cohen-row-traces, meagre-uniformity-aleph-one]
status: lean
lean: TopologyByExample.Alpha.cohen_display_gap
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
and [$\mathrm{non}(\mathcal M)=\aleph_1$](../axioms/meagre-uniformity-aleph-one.md).
Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space is
[$\alpha_1$](../properties/alpha-1.md). Yet the
[test on one array](alpha-hitting-display.md) fails.

More precisely, at the unique nonisolated point of some countable
Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md) space,
one disjoint converging array has a proper nonmeagre cofinite row
ideal and both later ideals full. The point fails $\alpha_{1.5}$. In fact another disjoint array at
the very same point has just the finite sets as cofinite row ideal.

## Proof

The [trace argument](cohen-alpha-1-5-implies-alpha-1.md) gives
the implication even at a point. By the [cardinal bounds](alpha-triple-cohen.md)
we have $\mathfrak p=\mathfrak b=\aleph_1$. Thus the
[single array construction](alpha-row-single-array.md) applies.
The proper cofinite row ideal witnesses failure of $\alpha_1$ at
its limit. By the pointwise implication, $\alpha_{1.5}$ must fail
there too. A disjoint array witnessing this failure admits no
cofinite capture on any infinite set of labels. Its cofinite ideal
therefore consists of the finite sets. $\blacksquare$
