---
name: 'Compact interval lifts'
order: 2
status: lean
lean: TopologyByExample.GammaTowers.Chain.block_compact
---
## Statement

For each basic interval $I$ and $k\in\mathbb N$, the lift
$I\cup\{n\in A(I):n\ge k\}$ is compact.

## Proof

Given an open cover of the lift, choose a basic neighbourhood
inside some member at each ordinal in $I$. Their ordinal parts
cover the [compact interval](../../ordinal-patches/results/base.md)
$I$, so finitely many suffice. By the [finite cover condition](traces.md)
the selected traces cover $A(I)$ except for finitely many
integers. The cutoffs cost only finitely many more, and a
finite number of additional members covers what remains. $\blacksquare$
