---
name: Diagonal retractions in arbitrary powers
status: lean
lean: TopologyByExample.PseudoArcConstruction.power_diagonal_retraction
---
## Statement

For $I\ne\varnothing$, every retraction of the power $P^I$ of the
pseudo-arc onto its diagonal is given by repeating a single input
coordinate in every output coordinate.

## Proof

Pick an output coordinate. The resulting map $P^I\to P$ takes every
constant vector to its common value, so it is a
[projection](operations-on-powers.md). All other output coordinates
agree with it. $\blacksquare$
