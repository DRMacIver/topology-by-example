---
name: 'Connectedness over a connected base'
order: 4
status: lean
lean: TopologyByExample.VerticalBernstein.section_connected
---
## Statement

The section $Y_S$ is connected if and only if $S$ is connected.

## Proof

*From the base to the section.* Suppose $S$ is connected. More
generally, let $Z$ be a connected subset of $S$ and $W$ open in $Y_S$
such that each fibre over $Z$ meets $W$ in a nonempty connected set.
A separation of $\pi^{-1}(Z)\cap W$ would project to a separation of
$Z$. The images are relatively open by [openness of projection](projection.md)
and disjoint by connectedness in each fibre. Take $Z=S$ and $W=Y_S$,
using [connectedness in the fibres](balls.md).

*From the section to the base.* The projection is continuous and onto. $\blacksquare$
