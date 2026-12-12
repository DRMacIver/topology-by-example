---
name: A countable power is prespectral iff the space is compact and prespectral
kind: transfer
operator: countable-power
clauses:
  - [~result.compact-open-basis, arg1.compact-open-basis]
  - [~result.compact-open-basis, arg1.compact]
  - [~arg1.compact-open-basis, ~arg1.compact, result.compact-open-basis]
status: lean
lean: TopologyByExample.prespectralSpace_pi_nat_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

The countable power $X^{\mathbb{N}}$ is [prespectral](../properties/compact-open-basis.md) if and only if $X$ is [compact](../properties/compact.md) and prespectral.

## Proof

Suppose the power is prespectral. It is weakly locally compact, so [$X$ is compact](countable-power-weakly-locally-compact.md). Given $x \in X$ and an open neighbourhood $U$ of $x$, choose a compact open neighbourhood of the constant sequence at $x$ inside $\pi_0^{-1}(U)$. Its projection onto the first coordinate is a compact open neighbourhood of $x$ contained in $U$, since $\pi_0$ is continuous and open.

Conversely, suppose $X$ is compact and prespectral. Inside any neighbourhood of a sequence $a$, take a basic open neighbourhood restricting only finitely many coordinates. At each restricted coordinate $i$, shrink the open set to a compact open neighbourhood of $a_i$. Leave all other factors equal to $X$. The product is still an open neighbourhood of $a$, and it is compact by [Tychonoff's theorem](tychonoff.md). $\blacksquare$
