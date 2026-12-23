---
name: Covering properties of finite blade fans
kind: transfer
operator: finite-blade-fan
clauses:
  - [~result.lindelof]
  - [~arg1.t1, ~result.metacompact]
  - [~arg1.t1, ~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.t1, ~arg1.second-countable, ~arg1.gdelta-space, result.gdelta-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.gDeltaSpace
lean_proof: "⟨TopologyByExample.BladeFan.not_lindelof (X := X) (k := none), fun h ↦ by let := h; exact TopologyByExample.BladeFan.not_metacompactSpace (X := X), fun h h' ↦ by let := h; let := h'; exact TopologyByExample.BladeFan.countablyMetacompactSpace_of (X := X), fun h h1 h2 ↦ by let := h; let := h1; let := h2; exact TopologyByExample.BladeFan.gDeltaSpace (X := X)⟩"
---
## Statement

Let $X$ be a nonempty space. The [finite blade fan](../operators/finite-blade-fan.md) $\Phi_{0}(X)$ is not [Lindelöf](../properties/lindelof.md). Let $X$ also be [T₁](../properties/t1.md). Then $\Phi_{0}(X)$ is not [metacompact](../properties/metacompact.md). If $\Phi_{0}(X)$ is [countably metacompact](../properties/countably-metacompact.md), then so is $X$. If $X$ is a [second countable](../properties/second-countable.md) [$G_\delta$ space](../properties/gdelta-space.md), then $\Phi_{0}(X)$ is a $G_\delta$ space.

## Proof

The set of all points $(y,t)$ of one blade with $t\ge\tfrac12$ is uncountable, closed and discrete. So $\Phi_{0}(X)$ is not Lindelöf.

Let $X$ be T₁. For $c\in C$ the set $X\times\{c\}\times\{1\}$ [is a closed copy](finite-blade-fan-bases.md) of $X$ in $\Phi_{0}(X)$. Countable metacompactness passes to closed subspaces, so $X$ is countably metacompact if $\Phi_{0}(X)$ is.

Let $x\in X$. The set $Y$ that consists of $\infty$ and all points $(x,c,t)$ with $c\in C$ and $t\in(0,1]$ is closed in $K$, and as a subspace of $\Phi_{0}(X)$ it is the finite blade fan over the space $\{x\}$. So $Y$ is [separable](finite-blade-fan-bases.md) but not Lindelöf, and hence it is [not metacompact](separable-metacompact-implies-lindelof.md). As metacompactness passes to closed subspaces, $\Phi_{0}(X)$ is not metacompact.

Now let $X$ also be a second countable $G_\delta$ space. Then $X\times C\times(0,1]$ has a countable base, and [it is a $G_\delta$ space](product-gdelta-space-second-countable.md). So every member of this base is the union of countably many closed subsets of $X\times C\times(0,1]$. The intersections of these sets with the sets $\{(y,t):t\ge 1/m\}$ are closed in $K$. Together with $\{\infty\}$ we obtain closed sets $N_0,N_1,\dots$ of $K$ such that, whenever $z$ is a point of an open set $U$ of $K$, there is a $k$ with $z\in N_k\subseteq U$.

For a point $z$ let $g_n(z)$ be the complement of the union of all $N_k$ with $k\le n$ and $z\notin N_k$. It is open in $K$ and contains $z$. Let $S_z$ be the set that consists of $z$ and all points that are not in the same blade as $z$. By the [description of the neighbourhoods](finite-blade-fan-bases.md), $g_n(z)\cap S_z$ is a neighbourhood of $z$ in $\Phi_{0}(X)$. Let $F$ be closed in $\Phi_{0}(X)$, and let $G_n$ be the union of the interiors in $\Phi_{0}(X)$ of the sets $g_n(z)\cap S_z$ with $z\in F$. Then $G_n$ is open and contains $F$. We show that $F=\bigcap_nG_n$.

Let $w\in\bigcap_nG_n$. For each $n$ there is a $z_n\in F$ with $w\in g_n(z_n)\cap S_{z_n}$. Either $w=z_n$, or $w$ and $z_n$ are not in the same blade. So $z_n\in S_w$. Let $U$ be an open neighbourhood of $w$ in $K$, and choose $k$ with $w\in N_k\subseteq U$. Since $w\in g_k(z_k)$, we have $z_k\in N_k$, and so $z_k\in U\cap S_w\cap F$. The sets $U\cap S_w$ form a neighbourhood base of $w$ in $\Phi_{0}(X)$, and $F$ is closed. So $w\in F$. $\blacksquare$
