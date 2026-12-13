---
name: If a countable power is countably metacompact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.CorePowerTransfers.countablyMetacompactSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.countablyMetacompactSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [countably metacompact](../properties/countably-metacompact.md), then $X$ is countably metacompact.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Given a countable open cover $\mathcal{U}$ of $X$, the preimages $\{\pi_0^{-1}(U) : U \in \mathcal{U}\}$ form a countable open cover of $X^{\mathbb{N}}$, which admits a point-finite open refinement $\mathcal{V}$. Then $\mathcal{W} = \{\delta^{-1}(V) : V \in \mathcal{V}\}$ is an open cover of $X$ refining $\mathcal{U}$, since $V \subseteq \pi_0^{-1}(U)$ implies $\delta^{-1}(V) \subseteq U$. For each $x \in X$, every $W \in \mathcal{W}$ containing $x$ is the preimage of some $V \in \mathcal{V}$ containing $\delta(x)$, and only finitely many such $V$ exist; hence $\mathcal{W}$ is point-finite. $\blacksquare$
