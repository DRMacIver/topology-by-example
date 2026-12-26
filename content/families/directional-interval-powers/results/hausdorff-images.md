---
name: 'Continuous maps into Hausdorff spaces'
status: lean
lean: TopologyByExample.DirectionalInterval.eq_of_cube
order: 16
---
## Statement

Every continuous map from $D^I$ into a Hausdorff space is constant
on each fibre of the [level projection](central-cube.md) $\Pi$.

## Proof

Any point of the fibre and its centre are
[limits of a common sequence](common-limits.md). A continuous
map into a Hausdorff space must take the same value at both,
since the image sequence has a unique limit. $\blacksquare$
