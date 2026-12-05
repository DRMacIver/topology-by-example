---
name: Closed-point wedges and compactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.compact, ~arg2.compact, result.compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact, arg1.compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact, arg2.compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.compactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is compact if and only if both $X$ and $Y$ are compact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified in $X \vee Y$.

*If $X$ and $Y$ are compact.* The canonical inclusions $X \to X \vee Y$ and $Y \to X \vee Y$ are continuous, so their images are compact subsets of $X \vee Y$. Their union is all of $X \vee Y$, and the union of two compact subsets is compact.

*If $X \vee Y$ is compact.* The retraction $X \vee Y \to X$ that is the identity on $X$ and sends every point of $Y$ to $x_0$ is a continuous surjection, so $X$ is compact as a continuous image of a compact space. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
