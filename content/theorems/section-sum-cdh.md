---
name: An obstruction to moving countable dense sets in a marked sum
kind: general
concerns: {properties: [countable-dense-homogeneous, separable, fixed-point-property]}
status: lean
lean: TopologyByExample.SectionSum.not_cdh
---
## Statement

If $K$ is second countable, Hausdorff and has no isolated points, then
[the marked sum](section-sum-density.md) $X(p,a)$ for a free ultrafilter
$p$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

The marks form a countable dense set. Their complement is dense in the
ordinary sum since in each row just one point was removed. The ordinary
sum is second countable, so this complement contains a countable set
dense in the ordinary topology, hence dense in the coarsening.

The [argument about fixed marks](section-sum-fixed.md) only needs the
Hausdorff assumption on the rows. Any homeomorphism fixes the marks on a member of the ultrafilter,
so it cannot carry the marks onto the second set. $\blacksquare$
