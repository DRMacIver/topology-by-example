---
name: The Babel cube is homeomorphic to its countable power
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_pi_nat
order: 3
---
## Statement

The product $\mathcal{B}^{\mathbb{N}}$ of countably many copies of $\mathcal{B}$ is homeomorphic
to $\mathcal{B}$.

## Proof

We use the space $\mathcal{N}$ and Step 1 of the proof of
[absorbing countable products of finite T₀ spaces](product-with-finite-spaces.md).
$\mathcal{B}^{\mathbb{N}}$ is the
product of the countable family of nonempty finite T₀ spaces in which each $X \in \mathcal{F}$ occurs once for
each $n \in \mathbb{N}$, so every homeomorphism class occurs infinitely often, so by Step 1 it is
homeomorphic to $\mathcal{N}$, which by Step 2 is homeomorphic to $\mathcal{B}$. $\blacksquare$
