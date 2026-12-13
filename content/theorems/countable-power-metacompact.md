---
name: If a countable power is metacompact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.metacompact, arg1.metacompact]
status: lean
lean: TopologyByExample.CorePowerTransfers.metacompactSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.metacompactSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [metacompact](../properties/metacompact.md), then $X$ is metacompact.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Given an open cover $\mathcal{U}$ of $X$, the preimages $\{\pi_0^{-1}(U) : U \in \mathcal{U}\}$ form an open cover of $X^{\mathbb{N}}$, which admits a point-finite open refinement $\mathcal{V}$. Then $\mathcal{W} = \{\delta^{-1}(V) : V \in \mathcal{V}\}$ is an open cover of $X$ refining $\mathcal{U}$, since $V \subseteq \pi_0^{-1}(U)$ implies $\delta^{-1}(V) \subseteq U$. For each $x \in X$, every $W \in \mathcal{W}$ containing $x$ is the preimage of some $V \in \mathcal{V}$ containing $\delta(x)$, and only finitely many such $V$ exist; hence $\mathcal{W}$ is point-finite. $\blacksquare$
