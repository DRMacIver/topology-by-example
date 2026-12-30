---
name: Its countable power is the Hilbert cube
status: lean
lean: TopologyByExample.ConeSquare.Higman.countable_power_cube
order: 2
---
## Statement

$X^{\mathbb N}$ is homeomorphic to the [Hilbert cube](../../hilbert-cube/index.md).

## Proof

Grouping the coordinates in successive pairs identifies $X^{\mathbb N}$
with $(X\times X)^{\mathbb N}$. Since [the square is a Hilbert cube](hilbert-cube-square.md),
this last space is homeomorphic to $Q^{\mathbb N}$.
A bijection $\mathbb N^2\to\mathbb N$ reindexes the interval factors to
give $Q$. $\blacksquare$
