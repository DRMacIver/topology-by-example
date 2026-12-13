---
name: If a countable power is fully T₄, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.fully-t4, arg1.fully-t4]
status: lean
lean: TopologyByExample.CorePowerTransfers.fullyT4Space_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.fullyT4Space_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [fully T₄](../properties/fully-t4.md), then $X$ is fully T₄.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Given an open cover $\mathcal{U}$ of $X$, the preimages $\{\pi_0^{-1}(U) : U \in \mathcal{U}\}$ form an open cover of $X^{\mathbb{N}}$, which admits an open point-star refinement $\mathcal{V}$. Then $\{\delta^{-1}(V) : V \in \mathcal{V}\}$ is an open cover of $X$. For each $x \in X$, choose $U \in \mathcal{U}$ such that every $V \in \mathcal{V}$ containing $\delta(x)$ lies in $\pi_0^{-1}(U)$. Then every $\delta^{-1}(V)$ containing $x$ satisfies $\delta^{-1}(V) \subseteq \delta^{-1}(\pi_0^{-1}(U)) = U$, so $\{\delta^{-1}(V) : V \in \mathcal{V}\}$ is an open point-star refinement of $\mathcal{U}$. $\blacksquare$
