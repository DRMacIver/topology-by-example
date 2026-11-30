---
name: 'If a countable power is pseudocompact, so is the space'
kind: transfer
operator: countable-power
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
status: lean
lean: TopologyByExample.pseudocompactSpace_of_pseudocompactSpace_pi_nat
lean_proof: fun _ ↦ TopologyByExample.pseudocompactSpace_of_pseudocompactSpace_pi_nat
---
## Statement

If $X^{\mathbb{N}}$ is [pseudocompact](../properties/pseudocompact.md), then $X$ is pseudocompact.

## Proof

Let $f$ be a continuous real function on $X$, and let $\pi_0 : X^{\mathbb{N}} \to X$ be the first projection. Then $f \circ \pi_0$ is continuous, so it is bounded. The map $\pi_0$ is surjective, since each $x \in X$ is the image of the constant sequence $(x, x, \dots)$, so $f$ has the same values as $f \circ \pi_0$ and is bounded. $\blacksquare$
