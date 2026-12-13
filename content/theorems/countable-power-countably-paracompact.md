---
name: If a countable power is countably paracompact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.CorePowerTransfers.countablyParacompactSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.countablyParacompactSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [countably paracompact](../properties/countably-paracompact.md), then $X$ is countably paracompact.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Given a countable open cover $\mathcal{U}$ of $X$, the preimages $\{\pi_0^{-1}(U) : U \in \mathcal{U}\}$ form a countable open cover of $X^{\mathbb{N}}$, which admits a locally finite open refinement $\mathcal{V}$. Then $\mathcal{W} = \{\delta^{-1}(V) : V \in \mathcal{V}\}$ is an open cover of $X$ refining $\mathcal{U}$, since $V \subseteq \pi_0^{-1}(U)$ implies $\delta^{-1}(V) \subseteq U$. For each $x \in X$, choose a neighbourhood $N$ of $\delta(x)$ in $X^{\mathbb{N}}$ meeting only finitely many $V \in \mathcal{V}$; then $\delta^{-1}(N)$ is a neighbourhood of $x$ meeting only finitely many sets in $\mathcal{W}$. $\blacksquare$
