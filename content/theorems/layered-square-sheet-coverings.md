---
name: Covering properties of layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [result.countably-metacompact]
  - [~result.lindelof]
  - [~arg1.t1, ~result.metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.not_metacompactSpace
lean_proof: "⟨TopologyByExample.Sheet.countablyMetacompactSpace (X := X) (P := unitInterval × unitInterval), TopologyByExample.Sheet.not_lindelofSpace (X := X) (P := unitInterval × unitInterval), fun h ↦ by let := h; exact TopologyByExample.Sheet.not_metacompactSpace (X := X) (P := unitInterval × unitInterval)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered square sheet](../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ is [countably metacompact](../properties/countably-metacompact.md) but not [Lindelöf](../properties/lindelof.md). If $X$ is a [T₁](../properties/t1.md) space, then $\Sigma_Q^{\ast}(X)$ is not [metacompact](../properties/metacompact.md).

## Proof

Let $L_n$ be the set of all points $(x,p)$ with $\ell(p)<n$. These sets are in $\mathcal J$, and their union is the whole space. If $F$ is closed in $\Sigma_Q^{\ast}(X)$, then the sets $L_n\setminus F$ are in $\mathcal J$, so they are closed, and $F$ is the intersection of their complements. So $\Sigma_Q^{\ast}(X)$ is a $G_\delta$ space, and hence it is [countably metacompact](gdelta-space-implies-countably-metacompact.md). The set $L_1$ is uncountable, closed and discrete. So $\Sigma_Q^{\ast}(X)$ is not Lindelöf.

Let $X$ be T₁, let $x\in X$, and suppose that $\Sigma_Q^{\ast}(X)$ is metacompact. Its closed subspace $Y=\{x\}\times Q$ is metacompact as well. Let $D$ be the set of all points of $Y$ whose second coordinate has level $0$. It is uncountable and in $\mathcal J$. The sets $Y\setminus(D\setminus\{d\})$ with $d\in D$ are open and cover $Y$. Let $\mathcal V$ be a point-finite open refinement of this cover, and for $d\in D$ let $V_d\in\mathcal V$ contain $d$. A member of $\mathcal V$ contains at most one point of $D$, so the sets $V_d$ are distinct.

Fix a countable base of $Q$. For each $d=(x,p_d)$ there are a member $B_d\ni p_d$ of the base, a number $n_d$ and a set $E_d$ with only countably many points of level at least $n_d$, such that $(\{x\}\times B_d)\setminus E_d\subseteq V_d$. Uncountably many points $d$ have the same $B_d=B$ and $n_d=n$. Let $d_0,d_1,\dots$ be distinct ones among them. The union of the sets $E_{d_i}$ has only countably many points of level at least $n$. So there is a point $p\in B$ of level $n$ with $(x,p)\notin E_{d_i}$ for all $i$. This point is in $V_{d_i}$ for every $i$, a contradiction. $\blacksquare$
