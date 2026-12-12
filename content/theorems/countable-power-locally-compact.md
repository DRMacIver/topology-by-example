---
name: A countable power is locally compact iff the space is compact and locally compact
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-compact, arg1.locally-compact]
  - [~result.locally-compact, arg1.compact]
  - [~arg1.locally-compact, ~arg1.compact, result.locally-compact]
status: lean
lean: TopologyByExample.locallyCompactSpace_pi_nat_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

The countable power $X^{\mathbb{N}}$ is [locally compact](../properties/locally-compact.md) if and only if $X$ is [compact](../properties/compact.md) and locally compact.

## Proof

Suppose the power is locally compact. It is weakly locally compact, so [$X$ is compact](countable-power-weakly-locally-compact.md). Given $x \in X$ and an open neighbourhood $U$ of $x$, choose a compact neighbourhood of the constant sequence at $x$ inside $\pi_0^{-1}(U)$. Its projection onto the first coordinate is a compact neighbourhood of $x$ contained in $U$, since $\pi_0$ is continuous and open.

Conversely, suppose $X$ is compact and locally compact. Inside any neighbourhood of a sequence $a$, take a basic open neighbourhood restricting only finitely many coordinates. At each restricted coordinate $i$, shrink the open set to a compact neighbourhood of $a_i$. Leave all other factors equal to $X$. The product is still a neighbourhood of $a$, and it is compact by [Tychonoff's theorem](tychonoff.md). $\blacksquare$
