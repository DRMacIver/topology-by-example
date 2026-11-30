---
name: Homeomorphic to its square
status: lean
lean: TopologyByExample.RationalsPower.nonempty_homeomorph_prod
order: 1
---
## Statement

$\mathbb{Q}^{\mathbb{N}}$ is homeomorphic to $\mathbb{Q}^{\mathbb{N}} \times \mathbb{Q}^{\mathbb{N}}$.

## Proof

This is the case $X = \mathbb{Q}$ of the theorem that
[a countable power is homeomorphic to its square and to its own countable power](../../../theorems/countable-power-square-and-power.md):
the map $x \mapsto ((x_{2n})_n, (x_{2n+1})_n)$, splitting a sequence into its terms
of even and of odd index, is a homeomorphism. $\blacksquare$
