---
name: 'Dieudonné completeness below measurable cardinals'
kind: implication
hypotheses: [t0, below-measurable, dieudonne-complete]
conclusion: realcompact
status: lean
lean: TopologyByExample.PiReal4.real_of_complete
cross_ids:
  pi-base: [T000916]
---
## Statement

A Dieudonné complete $T_0$ space of cardinality below every
measurable cardinal is realcompact.

## Proof

Fix a complete uniformity. Take an ultrafilter along which every
continuous real function converges. For each entourage $V$ choose a
decreasing sequence of symmetric entourages starting inside $V$,
each composing with itself into its predecessor. They form a base for
a coarser uniformity whose separated quotient is metrizable.

The quotient has cardinality below every measurable cardinal and
therefore is realcompact. The image ultrafilter converges there,
since all continuous real functions on the quotient pull back to
continuous functions on the original space. It follows that the
original ultrafilter is Cauchy for the coarser uniformity. In
particular it contains a set whose square lies in $V$.

As $V$ was arbitrary, completeness gives convergence in the original
space. The separated uniformity makes this space Tychonoff, and the
ultrafilter argument shows that its real evaluation embedding has
closed image.
$\blacksquare$
