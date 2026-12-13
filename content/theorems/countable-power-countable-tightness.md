---
name: If a countable power has countable tightness, so does the space
kind: transfer
operator: countable-power
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.CorePowerTransfers.countablyTightSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.countablyTightSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ has [countable tightness](../properties/countable-tightness.md), then $X$ has countable tightness.

## Proof

The diagonal map $\delta : X \to X^{\mathbb{N}}$ sending $x$ to the constant sequence $(x, x, \dots)$ is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). Let $A \subseteq X$ and $x \in \overline{A}$. Then $\delta(x) \in \overline{\delta(A)}$, so by countable tightness of $X^{\mathbb{N}}$ there is a countable subset $C \subseteq \delta(A)$ with $\delta(x) \in \overline{C}$. Choosing one point $a \in A$ with $\delta(a) = y$ for each $y \in C$ yields a countable subset $B \subseteq A$ with $\delta(B) = C$, and because $\delta$ is an embedding, $x \in \overline{B}$. $\blacksquare$
