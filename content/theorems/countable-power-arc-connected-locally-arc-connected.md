---
name: Countable powers of arc-connected locally arc-connected spaces are locally arc connected
kind: transfer
operator: countable-power
clauses:
- [~arg1.arc-connected, ~arg1.locally-arc-connected, result.locally-arc-connected]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_pi
lean_proof: "fun h₁ h₂ ↦ @TopologyByExample.locallyInjectivelyPathConnectedSpace_pi ℕ (fun _ ↦ X) (fun _ ↦ inferInstance) (fun _ ↦ h₁) (fun _ ↦ h₂)"
---
## Statement

The countable power $X^{\mathbb{N}}$ of an [arc connected](../properties/arc-connected.md),
[locally arc connected](../properties/locally-arc-connected.md) space $X$ is locally arc connected.

## Proof

Let $x \in X^{\mathbb{N}}$, and let $U$ be a basic open neighbourhood of $x$ in the product topology. Then $U = \prod_{n \in \mathbb{N}} U_n$, where each $U_n$ is an open neighbourhood of $x_n$ in $X$ and $U_n = X$ for all $n$ outside a finite set $F \subseteq \mathbb{N}$. For each $n \in F$, local arc connectedness of $X$ gives an open arc-connected neighbourhood $V_n$ of $x_n$ with $V_n \subseteq U_n$; for $n \notin F$, set $V_n = X$, which is open and arc connected by hypothesis. Then $V = \prod_{n \in \mathbb{N}} V_n$ is an open neighbourhood of $x$ contained in $U$.

To show that $V$ is arc connected, let $y, z \in V$ be distinct, and pick a coordinate $m \in \mathbb{N}$ with $y_m \ne z_m$. In coordinate $m$, choose an injective path $\gamma_m : I \to V_m$ from $y_m$ to $z_m$; in every other coordinate $n \ne m$, choose a path $\gamma_n : I \to V_n$ from $y_n$ to $z_n$ (using a constant path when $y_n = z_n$). The map $t \mapsto (\gamma_n(t))_{n \in \mathbb{N}}$ is a continuous path in $V$ from $y$ to $z$, and it is injective because its $m$-th coordinate $\gamma_m$ is injective. Thus every neighbourhood of $x$ contains an open arc-connected neighbourhood of $x$, so $X^{\mathbb{N}}$ is locally arc connected. $\blacksquare$
