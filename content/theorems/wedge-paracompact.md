---
name: Closed-point wedges and paracompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.paracompact, ~arg2.paracompact, result.paracompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.paracompact, arg1.paracompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.paracompact, arg2.paracompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.paracompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [paracompact](../properties/paracompact.md) if and only if both $X$ and $Y$ are paracompact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified to the glued point $g \in X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are paracompact.* Let $\mathcal{U}$ be an open cover of $X \vee Y$. Pull $\mathcal{U}$ back along $i_X$ and $i_Y$ to obtain open covers of $X$ and $Y$, and choose locally finite open refinements $\mathcal{V}_X$ of $\{i_X^{-1}(U) : U \in \mathcal{U}\}$ covering $X$ and $\mathcal{V}_Y$ of $\{i_Y^{-1}(U) : U \in \mathcal{U}\}$ covering $Y$. For each $V \in \mathcal{V}_X$, pick $U_V \in \mathcal{U}$ with $V \subseteq i_X^{-1}(U_V)$, and similarly for each $V \in \mathcal{V}_Y$ pick $U'_V \in \mathcal{U}$ with $V \subseteq i_Y^{-1}(U'_V)$.

Form four subfamilies of open subsets of $X \vee Y$:
- $\mathcal{W}_1 = \{i_X(V) : V \in \mathcal{V}_X,\ x_0 \notin V\}$;
- $\mathcal{W}_2 = \{i_X(V) \cup i_Y(i_Y^{-1}(U_V)) : V \in \mathcal{V}_X,\ x_0 \in V\}$;
- $\mathcal{W}_3 = \{i_Y(V) : V \in \mathcal{V}_Y,\ y_0 \notin V\}$;
- $\mathcal{W}_4 = \{i_X(i_X^{-1}(U'_V)) \cup i_Y(V) : V \in \mathcal{V}_Y,\ y_0 \in V\}$.

Each member of $\mathcal{W}_1$ and $\mathcal{W}_3$ avoids $g$ and has open preimage in its own summand and empty preimage in the other, so it is open in $X \vee Y$. Each member of $\mathcal{W}_2$ has preimage $V$ in $X$ and $i_Y^{-1}(U_V)$ in $Y$ (both containing the respective basepoints, since $x_0 \in V$ implies $g \in U_V$), so it is open in $X \vee Y$; likewise each member of $\mathcal{W}_4$ is open. Together $\mathcal{W} = \mathcal{W}_1 \cup \mathcal{W}_2 \cup \mathcal{W}_3 \cup \mathcal{W}_4$ covers $X \vee Y$ and refines $\mathcal{U}$.

By local finiteness of $\mathcal{V}_X$ at $x_0$ and of $\mathcal{V}_Y$ at $y_0$, both $\mathcal{W}_2$ and $\mathcal{W}_4$ are finite. It remains to check local finiteness of $\mathcal{W}_1$ and $\mathcal{W}_3$ at each point $z \in X \vee Y$.
- At $z = g$, choose open neighbourhoods $N_X$ of $x_0$ in $X$ and $N_Y$ of $y_0$ in $Y$ meeting only finitely many members of $\mathcal{V}_X$ and $\mathcal{V}_Y$, respectively. Then $i_X(N_X) \cup i_Y(N_Y)$ is an open neighbourhood of $g$ meeting only finitely many members of $\mathcal{W}_1 \cup \mathcal{W}_3$.
- At $z = i_X(x)$ with $x \ne x_0$, choose an open neighbourhood $N_X$ of $x$ in $X$ meeting only finitely many members of $\mathcal{V}_X$. Because $\{x_0\}$ is closed in $X$, the set $N = i_X(N_X \setminus \{x_0\})$ is an open neighbourhood of $z$ in $X \vee Y$ that misses every member of $\mathcal{W}_3$ and meets only finitely many members of $\mathcal{W}_1$.
- Exchanging the roles of $X$ and $Y$ gives the same at $z = i_Y(y)$ with $y \ne y_0$.

Thus $\mathcal{W}$ is a locally finite open refinement of $\mathcal{U}$ covering $X \vee Y$.

*If $X \vee Y$ is paracompact.* Because $\{x_0\}$ and $\{y_0\}$ are closed, $i_X$ and $i_Y$ embed $X$ and $Y$ as closed subspaces of $X \vee Y$. Since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), both $X$ and $Y$ are paracompact. $\blacksquare$
