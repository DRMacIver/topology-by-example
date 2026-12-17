---
name: van Mill–Pol stationary sequence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CoreProductTransfers.vanMillPolStationaryFactor_nonempty}
lean:
  type: "TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the van Mill–Pol stationary sequence space
---
## Definition

Fix the stationary co-stationary subset $B \subseteq \omega_1$ used in the [van Mill–Pol Baire space](../van-mill-pol-baire-space/index.md), with $\omega_1$ given the discrete topology. The space is the subspace
$$
X(B) = \{x \in \omega_1^{\mathbb{N}} : \sup_n x_n \in B\}
$$
of $\omega_1^{\mathbb{N}}$.

## Description

Because $B$ is stationary in $\omega_1$, the space $X(B)$ is [Baire](baire.md) and hence of second category.
