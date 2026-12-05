---
name: Closed-point wedges and weak local compactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.weakly-locally-compact, ~arg2.weakly-locally-compact, result.weakly-locally-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.weakly-locally-compact, arg1.weakly-locally-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.weakly-locally-compact, arg2.weakly-locally-compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [weakly locally compact](../properties/weakly-locally-compact.md) if and only if both $X$ and $Y$ are weakly locally compact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified to the glued point $g \in X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are weakly locally compact.* Let $z \in X \vee Y$.
- At $z = g$, choose compact subsets $K_X \subseteq X$ and $K_Y \subseteq Y$ and open sets $U_X \subseteq K_X$ and $U_Y \subseteq K_Y$ with $x_0 \in U_X$ and $y_0 \in U_Y$. Then $i_X(U_X) \cup i_Y(U_Y)$ is an open neighbourhood of $g$ contained in $i_X(K_X) \cup i_Y(K_Y)$, which is compact as the union of two continuous images of compact sets.
- At $z = i_X(x)$ with $x \ne x_0$, choose a compact subset $K_X \subseteq X$ and an open set $U_X \subseteq K_X$ with $x \in U_X$. If $x_0 \notin U_X$, then $i_X(U_X)$ is an open neighbourhood of $z$ in $X \vee Y$ contained in the compact set $i_X(K_X)$. If $x_0 \in U_X$, choose a compact subset $K_Y \subseteq Y$ and an open set $U_Y \subseteq K_Y$ with $y_0 \in U_Y$; then $i_X(U_X) \cup i_Y(U_Y)$ is an open neighbourhood of $z$ contained in the compact set $i_X(K_X) \cup i_Y(K_Y)$.
- Exchanging the roles of $X$ and $Y$ gives the same at $z = i_Y(y)$ with $y \ne y_0$.

*If $X \vee Y$ is weakly locally compact.* Because $\{x_0\}$ and $\{y_0\}$ are closed, $i_X$ embeds $X$ as a closed subspace of $X \vee Y$. For any $x \in X$, choose a compact set $K \subseteq X \vee Y$ and an open set $U \subseteq K$ with $i_X(x) \in U$. Since $i_X(X)$ is closed in $X \vee Y$, the intersection $K \cap i_X(X)$ is a closed subset of the compact set $K$, hence compact, and its preimage $i_X^{-1}(K)$ is compact in $X$ and contains the open neighbourhood $i_X^{-1}(U)$ of $x$. Thus $X$ is weakly locally compact. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
