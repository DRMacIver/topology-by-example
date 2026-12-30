---
name: Failure of Lindelöfness in the cube
status: lean
lean: TopologyByExample.ProjectiveParity.Family.not_lindelof_cube
order: 50
---
## Statement

The cube $X^3$ fails to be Lindelöf.

## Proof

Each summand $X_i$ is a retract of $X$. Send every other
summand constantly to a chosen point of $X_i$. Taking the
product of these three retractions gives a continuous
surjection from $X^3$ onto the
[non-Lindelöf product](triple.md) $X_0\times X_1\times X_2$. $\blacksquare$
