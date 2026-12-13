---
name: A countable power has a σ-locally finite base iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ has a σ-locally finite base.

## Proof

*If $X$ has a σ-locally finite base.* Write $\mathcal{B} = \bigcup_{k \in \mathbb{N}} \mathcal{B}_k$ for a base of $X$ where each $\mathcal{B}_k$ is locally finite. For each finite subset $F \subseteq \mathbb{N}$ and each map $\kappa : F \to \mathbb{N}$, let $\mathcal{C}_{F, \kappa}$ be the family of all basic open sets $\prod_{n \in F} U_n \times \prod_{n \notin F} X$ with $U_n \in \mathcal{B}_{\kappa(n)}$ for $n \in F$. There are countably many pairs $(F, \kappa)$, and $\bigcup_{F, \kappa} \mathcal{C}_{F, \kappa}$ is a base for the product topology on $X^{\mathbb{N}}$. To see that $\mathcal{C}_{F, \kappa}$ is locally finite, let $x \in X^{\mathbb{N}}$. For each $n \in F$, choose a neighbourhood $N_n$ of $x_n$ in $X$ meeting only finitely many sets in $\mathcal{B}_{\kappa(n)}$. Then $M = \prod_{n \in F} N_n \times \prod_{n \notin F} X$ is a neighbourhood of $x$ in $X^{\mathbb{N}}$; any set in $\mathcal{C}_{F, \kappa}$ meeting $M$ has its $n$-th factor meeting $N_n$ for every $n \in F$, so only finitely many sets in $\mathcal{C}_{F, \kappa}$ meet $M$.

*If $X^{\mathbb{N}}$ has a σ-locally finite base.* The diagonal map $\delta : X \to X^{\mathbb{N}}$ sending $x$ to the constant sequence $(x, x, \dots)$ is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). Pulling back each locally finite layer of a σ-locally finite base of $X^{\mathbb{N}}$ along $\delta$ gives a σ-locally finite base of $X$. $\blacksquare$
