---
name: If a countable power is Fréchet–Urysohn, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.CorePowerTransfers.frechetUrysohnSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.frechetUrysohnSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is Fréchet–Urysohn.

## Proof

The diagonal map $\delta : X \to X^{\mathbb{N}}$ sending $x$ to the constant sequence $(x, x, \dots)$ is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). Let $A \subseteq X$ and $x \in \overline{A}$. Then $\delta(x) \in \overline{\delta(A)}$, so there is a sequence $(\delta(a_n))$ in $\delta(A)$ with $a_n \in A$ converging to $\delta(x)$. Because $\delta$ is an embedding, $(a_n)$ converges to $x$. $\blacksquare$
