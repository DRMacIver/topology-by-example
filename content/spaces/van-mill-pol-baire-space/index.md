---
name: van Mill–Pol Baire space
construction: base
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the van Mill–Pol Baire space
---
## Definition

Fix a stationary co-stationary subset $B \subseteq \omega_1$ (from an Ulam partition of $\omega_1$). For any stationary set $S \subseteq \omega_1$, let $X(S)$ be the space of finite subsets of $\omega_1$ whose supremum lies in $S$ (in the appropriate stationary Baire topology). The **van Mill–Pol Baire space** is the disjoint sum $X(B) \sqcup X(\omega_1 \setminus B)$.

## Description

Both summands $X(B)$ and $X(\omega_1 \setminus B)$ are Baire spaces, so their disjoint sum $X$ is a Baire space, yet its countable power $X^{\mathbb{N}}$ is not a Baire space.
