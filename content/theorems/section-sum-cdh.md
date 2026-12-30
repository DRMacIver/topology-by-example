---
name: 'Marked sums of second countable Hausdorff spaces without isolated points are not countable dense homogeneous'
kind: general
concerns: {properties: [countable-dense-homogeneous, separable, fixed-point-property]}
status: lean
lean: TopologyByExample.SectionSum.not_cdh
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space without
[isolated points](../properties/has-isolated-point.md), and let $p$ be an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$. Then no
[marked sum](section-sum-density.md) $X(p,a)$ of copies of $K$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

The marks form a countable dense set. Their complement is dense in the
ordinary sum since in each row just one point was removed. The ordinary
sum is second countable, so this complement contains a countable set
dense in the ordinary topology, hence dense in the coarsening.

The [argument about fixed marks](section-sum-fixed.md) uses only that the
rows are Hausdorff. It needs neither that $p$ is free nor that the ordinary
sum is compactly generated. So any homeomorphism of $X(p,a)$ fixes the marks
of a set of rows belonging to $p$, and cannot carry the set of marks onto the
second set, which contains no mark. $\blacksquare$
