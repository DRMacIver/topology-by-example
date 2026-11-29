---
name: A space embeds in its countable power as the constant sequences
kind: general
status: lean
lean: TopologyByExample.isEmbedding_const_pi_nat
concerns:
  operators: [countable-power]
---
## Statement

Let $X$ be a space and let $\delta : X \to X^{\mathbb{N}}$ send $x$ to the
constant sequence $(x, x, \dots)$. Then $\delta$ is an embedding: it is injective,
and it is a homeomorphism of $X$ onto its image $\delta(X)$ with the subspace
topology of $X^{\mathbb{N}}$.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections. Each composite
$\pi_n \circ \delta$ is the identity of $X$, so $\delta$ is continuous, and it is
injective since $\pi_0 \circ \delta$ is. It remains to show that $\delta$ maps
open sets of $X$ to open sets of $\delta(X)$. Let $U \subseteq X$ be open. A
constant sequence $(x, x, \dots)$ lies in $\pi_0^{-1}(U)$ exactly when $x \in U$,
so $\delta(U) = \delta(X) \cap \pi_0^{-1}(U)$, which is open in $\delta(X)$.
$\blacksquare$
