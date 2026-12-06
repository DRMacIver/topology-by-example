---
name: Closed-point wedges and σ-compactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sigma-compact, ~arg2.sigma-compact, result.sigma-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sigma-compact, arg1.sigma-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sigma-compact, arg2.sigma-compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [σ-compact](../properties/sigma-compact.md) if and only if both $X$ and $Y$ are σ-compact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified in $X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are σ-compact.* Write $X = \bigcup_{n=0}^{\infty} K_n$ and $Y = \bigcup_{n=0}^{\infty} L_n$ with all $K_n$ and $L_n$ compact. Since $i_X$ and $i_Y$ are continuous, each $i_X(K_n) \cup i_Y(L_n)$ is a compact subset of $X \vee Y$, and their union is all of $X \vee Y$. Hence $X \vee Y$ is σ-compact.

*If $X \vee Y$ is σ-compact.* Write $X \vee Y = \bigcup_{n=0}^{\infty} M_n$ with each $M_n$ compact. The retraction $r_X : X \vee Y \to X$ that is the identity on $X$ and sends every point of $Y$ to $x_0$ is a continuous surjection, so $X = \bigcup_{n=0}^{\infty} r_X(M_n)$ expresses $X$ as a countable union of compact subsets. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
