---
name: Collapsing the attached sequence
status: lean
lean: TopologyByExample.HartModifiedCocountable.continuous_collapse
---
## Statement

The map $q:X\to Y\cup\{*\}$ that fixes $Y$ and sends all of $Z$ to $*$ is
continuous when the target has the cocountable topology.

## Proof

The inverse image of a countable set is countable, because every fibre is
countable. Therefore the inverse image of a nonempty cocountable open set
has countable complement. Its trace on $Z$ is either empty or all of $Z$,
so that inverse image is open in $X$. $\blacksquare$
