---
name: If a countable power is paracompact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.CorePowerTransfers.paracompactSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.paracompactSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [paracompact](../properties/paracompact.md), then $X$ is paracompact.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Given an open cover $\{U_i : i \in I\}$ of $X$, the sets $\{\pi_0^{-1}(U_i) : i \in I\}$ form an open cover of $X^{\mathbb{N}}$, which admits a locally finite open refinement $\{V_j : j \in J\}$. Then $\{\delta^{-1}(V_j) : j \in J\}$ is an open cover of $X$. Whenever $V_j \subseteq \pi_0^{-1}(U_i)$, we have $\delta^{-1}(V_j) \subseteq \delta^{-1}(\pi_0^{-1}(U_i)) = U_i$, so it refines $\{U_i\}$. For each $x \in X$, choose a neighbourhood $N$ of $\delta(x)$ in $X^{\mathbb{N}}$ meeting only finitely many $V_j$; then $\delta^{-1}(N)$ is a neighbourhood of $x$ meeting $\delta^{-1}(V_j)$ only when $N$ meets $V_j$, hence meeting only finitely many $\delta^{-1}(V_j)$. $\blacksquare$
