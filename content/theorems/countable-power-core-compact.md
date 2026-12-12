---
name: A countable power is core-compact iff the space is compact and core-compact
kind: transfer
operator: countable-power
clauses:
  - [~result.core-compact, arg1.core-compact]
  - [~result.core-compact, arg1.compact]
  - [~arg1.core-compact, ~arg1.compact, result.core-compact]
status: lean
lean: TopologyByExample.coreCompactSpace_pi_nat_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.coreCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

The countable power $X^{\mathbb{N}}$ is [core-compact](../properties/core-compact.md) if and only if $X$ is [compact](../properties/compact.md) and core-compact.

## Proof

Suppose the power is core-compact. The diagonal map is a section of the projection $\pi_0$, so $X$ is a retract of the power. To see directly that $X$ is core-compact, let $x \in U$ with $U$ open in $X$. Choose an open neighbourhood $V \ll \pi_0^{-1}(U)$ of the constant sequence at $x$. Then $\pi_0(V)$ is open and $\pi_0(V) \ll U$, since any open cover of $U$ pulls back to an open cover of $\pi_0^{-1}(U)$.

If $X$ is nonempty, take $U=X$. The open set $V$ contains a basic neighbourhood restricting only finitely many coordinates. For an unrestricted coordinate $i$ we have $\pi_i(V)=X$, so the same cover argument gives $X\ll X$. Thus $X$ is compact. The empty space is compact as well.

Conversely, suppose $X$ is compact and core-compact. Given a basic open neighbourhood of a sequence, shrink each of its finitely many restricted factors $U_i$ to an open neighbourhood $V_i \ll U_i$ of the corresponding term. The remaining factors together form a compact space $Y$ by [Tychonoff's theorem](tychonoff.md), so $Y \ll Y$. By the [binary product argument](product-core-compact.md), the product of the smaller sets with $Y$ is way below the original basic neighbourhood. This suffices, since every open neighbourhood contains a basic one. $\blacksquare$
