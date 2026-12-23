---
name: Covering properties of square sheets
kind: transfer
operator: square-sheet
clauses:
  - [~arg1.lindelof, result.lindelof]
  - [~result.lindelof, arg1.lindelof]
  - [~arg1.t1, ~result.countably-metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.not_countablyMetacompactSpace
lean_proof: "⟨(TopologyByExample.Sheet.lindelofSpace_iff (X := X) (P := unitInterval × unitInterval)).2, (TopologyByExample.Sheet.lindelofSpace_iff (X := X) (P := unitInterval × unitInterval)).1, fun h ↦ by let := h; exact TopologyByExample.Sheet.not_countablyMetacompactSpace (X := X) (P := unitInterval × unitInterval)⟩"
---
## Statement

Let $X$ be a nonempty space. The [square sheet](../operators/square-sheet.md) $\Sigma_Q(X)$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is. If $X$ is a [T₁](../properties/t1.md) space, then $\Sigma_Q(X)$ is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

The projection of $\Sigma_Q(X)$ to $X$ is continuous and surjective. So $X$ is Lindelöf if $\Sigma_Q(X)$ is. Conversely, let $X$ be Lindelöf, and let $\mathcal W$ be an open cover of $\Sigma_Q(X)$. The product $X\times Q$ [is Lindelöf](product-lindelof-compact-factor.md). For each $z$ choose $W_z\in\mathcal W$ and a neighbourhood $U_z\setminus E_z\subseteq W_z$ of $z$, with $U_z$ open in the product and $E_z$ countable. Countably many sets $U_z$ cover the product. The corresponding sets $W_z$ cover all but countably many points, and countably many further members of $\mathcal W$ cover the rest.

Let $X$ be T₁, let $x\in X$, and suppose that $\Sigma_Q(X)$ is countably metacompact. Then so is its closed subspace $Y=\{x\}\times Q$. Let $q_0,q_1,\dots$ be distinct points of $Q$ such that $\{q_m:m\ge n\}$ is dense for every $n$, and put $F_n=\{(x,q_m):m\ge n\}$. These sets are countable, so they are closed. They are decreasing and have empty intersection. So there are [open sets $G_n\supseteq F_n$ of $Y$ with empty intersection](countably-metacompact-decreasing-closed-sets.md). For $m\ge n$ there are an open set $V_m\ni q_m$ of $Q$ and a countable set $E_m$ with $(\{x\}\times V_m)\setminus E_m\subseteq G_n$. The complement of $\bigcup_{m\ge n}V_m$ is nowhere dense in $Q$. So the set of all $p$ with $(x,p)\notin G_n$ is contained in the union of a nowhere dense set and a countable set, and it is meagre in $Q$. By the Baire category theorem there is a point $p$ with $(x,p)\in G_n$ for all $n$, a contradiction. $\blacksquare$
