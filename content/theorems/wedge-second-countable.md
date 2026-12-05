---
name: Closed-point wedges and second countability
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.second-countable, ~arg2.second-countable, result.second-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.second-countable, arg1.second-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.second-countable, arg2.second-countable]
status: lean
lean: TopologyByExample.ClosedPointWedge.secondCountableTopology_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [second countable](../properties/second-countable.md) if and only if both $X$ and $Y$ are second countable.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified to the glued point $g \in X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are second countable.* Let $\mathcal{B}_X$ and $\mathcal{B}_Y$ be countable bases for $X$ and $Y$, respectively. Define three countable families of subsets of $X \vee Y$:
- $\mathcal{B}_1 = \{i_X(U \setminus \{x_0\}) : U \in \mathcal{B}_X\}$;
- $\mathcal{B}_2 = \{i_Y(V \setminus \{y_0\}) : V \in \mathcal{B}_Y\}$;
- $\mathcal{B}_3 = \{i_X(U) \cup i_Y(V) : U \in \mathcal{B}_X,\ V \in \mathcal{B}_Y,\ x_0 \in U,\ y_0 \in V\}$.

Because $\{x_0\}$ and $\{y_0\}$ are closed, every member of $\mathcal{B}_1$ and $\mathcal{B}_2$ avoids $g$ and has open preimages in $X$ and $Y$, so it is open in $X \vee Y$. Every member of $\mathcal{B}_3$ has preimages $U$ and $V$ in $X$ and $Y$, so it is also open in $X \vee Y$. Thus $\mathcal{B} = \mathcal{B}_1 \cup \mathcal{B}_2 \cup \mathcal{B}_3$ is a countable family of open sets.

To see that $\mathcal{B}$ is a base for $X \vee Y$, let $W$ be an open set containing $z \in X \vee Y$.
- If $z = g$, choose $U \in \mathcal{B}_X$ with $x_0 \in U \subseteq i_X^{-1}(W)$ and $V \in \mathcal{B}_Y$ with $y_0 \in V \subseteq i_Y^{-1}(W)$; then $g \in i_X(U) \cup i_Y(V) \subseteq W$ with $i_X(U) \cup i_Y(V) \in \mathcal{B}_3$.
- If $z = i_X(x)$ with $x \ne x_0$, then $i_X^{-1}(W) \setminus \{x_0\}$ is an open neighbourhood of $x$ in $X$, so there is $U \in \mathcal{B}_X$ with $x \in U \subseteq i_X^{-1}(W) \setminus \{x_0\}$, giving $z \in i_X(U \setminus \{x_0\}) \subseteq W$ with $i_X(U \setminus \{x_0\}) \in \mathcal{B}_1$.
- Exchanging the roles of $X$ and $Y$ gives the same if $z = i_Y(y)$ with $y \ne y_0$.

*If $X \vee Y$ is second countable.* Because $\{x_0\}$ and $\{y_0\}$ are closed, $i_X$ and $i_Y$ embed $X$ and $Y$ as subspaces of $X \vee Y$. Since [subspaces of second countable spaces are second countable](subspace-second-countable.md), both $X$ and $Y$ are second countable. $\blacksquare$
