---
name: 'Menger finite powers without polarized partitions under $\mathfrak u<\mathfrak d$'
kind: general
concerns:
  properties: [omega-menger, menger]
status: lean
lean: TopologyByExample.PolarizedCovers.menger_counterexample
---
## Statement

If the ultrafilter number $\mathfrak u$ is smaller than the
[dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$, there is a set of reals of size $\mathfrak u$ with
[Menger](../properties/menger.md) finite powers for which the
[polarized partition relation](polarized-omega-covers.md) fails.

## Proof

Take a [base of size $\mathfrak u$](polarized-block-cardinal.md) for
a free ultrafilter, coded inside the real Cantor set. The coordinate
tests [prevent splitting](polarized-ultrafilter-base.md), so
[polarized partitions fail](polarized-omega-blocks.md). The space is
[$\omega$-Menger by the bound below $\mathfrak d$](polarized-omega-cardinal.md),
which gives the [Menger property in every finite power](omega-selection-powers.md). $\blacksquare$
