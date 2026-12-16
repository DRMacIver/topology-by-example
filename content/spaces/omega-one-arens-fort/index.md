---
name: $\omega_1$-Arens–Fort space
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.OmegaOneArensFort.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.OmegaOneArensFort.instNontrivial
lean:
  type: TopologyByExample.OmegaOneArensFort
  module: TopologyByExample.Spaces.CuratedPruningPass2Spaces
forms:
  subject: the $\omega_1$-Arens–Fort space
---
## Definition

Take a distinguished point $\infty$ together with $\omega_1 \times \omega_1$. Declare every point of $\omega_1 \times \omega_1$ isolated, and declare a set $U$ containing $\infty$ to be open if for all but countably many $\alpha < \omega_1$, the set $\{\beta < \omega_1 : (\alpha, \beta) \notin U\}$ is countable.

## Description

This [Hausdorff](t2.md) [P-space](p-space.md) is not [radial](radial.md).
