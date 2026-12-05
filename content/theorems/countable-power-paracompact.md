---
name: A paracompact countable power has a paracompact factor if the factor has a closed point
kind: transfer
operator: countable-power
clauses:
  - [~arg1.has-closed-point, ~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_of_paracompactSpace_pi_nat
lean_proof: "fun hX hP ↦ by let := hX; let := hP; exact TopologyByExample.paracompactSpace_of_paracompactSpace_pi_nat"
---
## Statement

If $X$ [has a closed point](../properties/has-closed-point.md) and the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [paracompact](../properties/paracompact.md), then $X$ is paracompact.

## Proof

Choose a closed point $x_0 \in X$, and define $f : X \to X^{\mathbb{N}}$ by $f(x)_0 = x$ and $f(x)_n = x_0$ for all $n \ge 1$. Each coordinate of $f$ is continuous, and the projection $\pi_0 : X^{\mathbb{N}} \to X$ is a continuous left inverse to $f$, so $f$ is an embedding. Its image is $\bigcap_{n \ge 1} \pi_n^{-1}(\{x_0\})$, which is an intersection of closed sets and therefore closed in $X^{\mathbb{N}}$. Thus $X$ embeds as a closed subspace of $X^{\mathbb{N}}$, and since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $X$ is paracompact. $\blacksquare$
