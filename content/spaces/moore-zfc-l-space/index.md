---
name: Moore's ZFC L-space
aliases: [Moore L-space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_nonempty}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: Moore's ZFC L-space
---
## Definition

Fix a $\mathbb{Z}$-linearly independent family $(z_\alpha)_{\alpha < \omega_1}$ in the additive circle $\mathbb{R}/\mathbb{Z}$, a coherent sequence of finite-to-one functions on $\omega_1$, and the oscillation function $\operatorname{osc}(\alpha, \beta)$ along lower traces of minimal walks on $\omega_1$. **Moore's ZFC L-space** is the set $\omega_1$ endowed with the topology induced by the embedding
$$\beta \longmapsto \bigl(\alpha \mapsto (\operatorname{osc}(\alpha, \beta) + 1) \cdot z_\alpha\bigr) \in (\mathbb{R}/\mathbb{Z})^{\omega_1}.$$

## Description

Constructed in ZFC without extra set-theoretic axioms, Moore's L-space is regular, hereditarily Lindelöf (hence perfectly normal and Lindelöf), and not separable.
