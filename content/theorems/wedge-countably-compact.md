---
name: Closed-point wedges and countable compactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countably-compact, ~arg2.countably-compact, result.countably-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-compact, arg1.countably-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-compact, arg2.countably-compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [countably compact](../properties/countably-compact.md) if and only if both $X$ and $Y$ are countably compact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified in $X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are countably compact.* Let $\mathcal{U}$ be a countable open cover of $X \vee Y$. The preimages $\{i_X^{-1}(U) : U \in \mathcal{U}\}$ and $\{i_Y^{-1}(U) : U \in \mathcal{U}\}$ are countable open covers of $X$ and $Y$, so there are finite subfamilies $\mathcal{U}_X, \mathcal{U}_Y \subseteq \mathcal{U}$ whose preimages cover $X$ and $Y$, respectively. Then $\mathcal{U}_X \cup \mathcal{U}_Y$ is a finite subcover of $X \vee Y$.

*If $X \vee Y$ is countably compact.* The retraction $r_X : X \vee Y \to X$ that is the identity on $X$ and sends every point of $Y$ to $x_0$ is a continuous surjection. Given a countable open cover $\mathcal{V}$ of $X$, the preimages $\{r_X^{-1}(V) : V \in \mathcal{V}\}$ form a countable open cover of $X \vee Y$, which has a finite subcover; the corresponding members of $\mathcal{V}$ cover $X$. Thus $X$ is countably compact. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
