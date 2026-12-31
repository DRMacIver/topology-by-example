---
name: Every higher finite power is the Hilbert cube
status: lean
lean: TopologyByExample.ConeSquare.Higman.higher_powers
order: 3
---
## Statement

$X^n$ is homeomorphic to the [Hilbert cube](../../hilbert-cube/index.md)
for every integer $n\ge2$.

## Proof

Splitting off the first coordinate of the [countable power](countable-power.md)
gives $X\times Q\cong X\times X^{\mathbb N}\cong X^{\mathbb N}\cong Q$.
Starting with [the square](hilbert-cube-square.md), multiplying by $X$
therefore gives another copy of $Q$ at each step. $\blacksquare$
