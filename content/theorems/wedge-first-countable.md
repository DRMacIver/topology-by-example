---
name: Closed-point wedges and first countability
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.first-countable, ~arg2.first-countable, result.first-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.first-countable, arg1.first-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.first-countable, arg2.first-countable]
status: lean
lean: TopologyByExample.ClosedPointWedge.firstCountableTopology_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [first countable](../properties/first-countable.md) if and only if both $X$ and $Y$ are first countable.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified to the glued point $g \in X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are first countable.* Let $z \in X \vee Y$.
- At $z = g$, choose countable open neighbourhood bases $\mathcal{B}_X$ of $x_0$ in $X$ and $\mathcal{B}_Y$ of $y_0$ in $Y$. The family $\{i_X(U) \cup i_Y(V) : U \in \mathcal{B}_X,\ V \in \mathcal{B}_Y\}$ is countable and consists of open neighbourhoods of $g$ in $X \vee Y$. For any open neighbourhood $W$ of $g$, the preimages $i_X^{-1}(W)$ and $i_Y^{-1}(W)$ are open neighbourhoods of $x_0$ and $y_0$, so there are $U \in \mathcal{B}_X$ with $U \subseteq i_X^{-1}(W)$ and $V \in \mathcal{B}_Y$ with $V \subseteq i_Y^{-1}(W)$, giving $i_X(U) \cup i_Y(V) \subseteq W$.
- At $z = i_X(x)$ with $x \ne x_0$, choose a countable open neighbourhood base $\mathcal{B}_x$ of $x$ in $X$. Because $\{x_0\}$ is closed in $X$, each set $i_X(U \setminus \{x_0\})$ with $U \in \mathcal{B}_x$ is an open neighbourhood of $z$ in $X \vee Y$. If $W$ is an open neighbourhood of $z$, then $i_X^{-1}(W) \setminus \{x_0\}$ is an open neighbourhood of $x$ in $X$ and therefore contains some $U \in \mathcal{B}_x$, so $i_X(U \setminus \{x_0\}) \subseteq W$.
- Exchanging the roles of $X$ and $Y$ gives the same at $z = i_Y(y)$ with $y \ne y_0$.

*If $X \vee Y$ is first countable.* Because $\{x_0\}$ and $\{y_0\}$ are closed, $i_X$ and $i_Y$ embed $X$ and $Y$ as subspaces of $X \vee Y$. Since [subspaces of first countable spaces are first countable](subspace-first-countable.md), both $X$ and $Y$ are first countable. $\blacksquare$
