---
name: Closed-point wedges and separability
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.separable, ~arg2.separable, result.separable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.separable, arg1.separable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.separable, arg2.separable]
status: lean
lean: TopologyByExample.ClosedPointWedge.separableSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [separable](../properties/separable.md) if and only if both $X$ and $Y$ are separable.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified in $X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are separable.* Choose countable dense subsets $D_X \subseteq X$ and $D_Y \subseteq Y$. The set $D = i_X(D_X) \cup i_Y(D_Y)$ is countable. If $W$ is a nonempty open subset of $X \vee Y$, then either $i_X^{-1}(W)$ is a nonempty open subset of $X$, in which case it meets $D_X$ and $W$ meets $i_X(D_X)$, or $i_Y^{-1}(W)$ is a nonempty open subset of $Y$, in which case it meets $D_Y$ and $W$ meets $i_Y(D_Y)$. Hence $D$ is dense in $X \vee Y$.

*If $X \vee Y$ is separable.* The retraction $r_X : X \vee Y \to X$ that is the identity on $X$ and sends every point of $Y$ to $x_0$ is a continuous surjection. If $D \subseteq X \vee Y$ is countable and dense, then $r_X(D)$ is countable and dense in $X$, so $X$ is separable. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
