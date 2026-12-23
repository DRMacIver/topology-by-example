---
name: Covering properties of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg2.t1, ~result.lindelof, arg1.lindelof]
  - [~arg1.t1, ~arg2.t1, ~result.lindelof, arg2.lindelof]
  - [~arg1.t1, ~arg2.t1, ~result.metacompact, arg1.metacompact]
  - [~arg1.t1, ~arg2.t1, ~result.metacompact, arg2.metacompact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-metacompact, arg2.countably-metacompact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-paracompact, arg2.countably-paracompact]
  - [~arg1.lindelof, ~arg2.sigma-compact, result.lindelof]
  - [~arg1.sigma-compact, ~arg2.lindelof, result.lindelof]
  - [~arg1.t1, ~arg1.metacompact, ~arg2.compact, result.metacompact]
  - [~arg1.t1, ~arg1.compact, ~arg2.metacompact, result.metacompact]
  - [~arg1.t1, ~arg2.t1, ~arg1.metacompact, ~arg2.countable, result.metacompact]
  - [~arg1.t1, ~arg1.countable, ~arg2.metacompact, result.metacompact]
  - [~arg1.t1, ~arg2.t1, ~arg1.countably-metacompact, ~arg2.countable, result.countably-metacompact]
  - [~arg1.t1, ~arg1.countable, ~arg2.countably-metacompact, result.countably-metacompact]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.metacompactSpace_factors
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.lindelofSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.lindelofSpace_factors (X := X) (L := Y)).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.metacompactSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.metacompactSpace_factors (X := X) (L := Y)).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_factors (X := X) (L := Y)).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyParacompactSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyParacompactSpace_factors (X := X) (L := Y)).2, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.lindelofSpace_of_sigmaCompact_right, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.lindelofSpace_of_sigmaCompact_left, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_compact_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_compact_left, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_countable_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_countable_left, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_countable_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_countable_left⟩"
---
## Statement

Let $X$ and $L$ be [T₁ spaces](../properties/t1.md), where $X$ has at least two points and $L$ is nonempty, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. If the wedge is [Lindelöf](../properties/lindelof.md), [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md), then both $X$ and $L$ have the same property. Conversely:

- The wedge is Lindelöf if one of the two spaces is Lindelöf and the other is [σ-compact](../properties/sigma-compact.md).
- It is metacompact if one of the two spaces is metacompact and the other is [compact](../properties/compact.md) or [countable](../properties/countable.md).
- It is countably metacompact if one of the two spaces is countably metacompact and the other is countable.

## Proof

The first claim holds because the wedge contains closed subspaces homeomorphic to $X$ and to $L$, and all four properties pass to closed subspaces.

*The Lindelöf property.* The product of a Lindelöf space and a compact space [is Lindelöf](product-lindelof-compact-factor.md). So the product of a Lindelöf space and a σ-compact space is a countable union of Lindelöf spaces, hence Lindelöf. The wedge is a continuous image of $X\times L$.

*Metacompactness.* If the product $X\times L$ is metacompact, so is the wedge. To see this, let $\mathcal U$ be an open cover of the wedge. The inverse images of its members form an open cover of $X\times L$. This has a point-finite open refinement $\mathcal V$. For $V\in\mathcal V$ the set of all $[x,l]$ with $(x,l)\in V$ and $x\ne x_0$ is open. These sets, with one member of $\mathcal U$ that contains the vertex, form a point-finite open refinement of $\mathcal U$. For a countable cover $\mathcal U$ the same argument shows that the wedge is countably metacompact if the product is.

The product of a metacompact and a compact space [is metacompact](product-metacompact-compact-factor.md). It remains to consider a countable T₁ space $C$ with the points $c_0,c_1,\dots$, listed without repetition, and a metacompact space $Y$. Let $\mathcal U$ be an open cover of $C\times Y$. The set $C_k=C\setminus\{c_i:i<k\}$ is open. For each $k$ the space $Y$ has a point-finite open cover $\mathcal V_k$ such that for each $V\in\mathcal V_k$ there is a $U_V\in\mathcal U$ with $\{c_k\}\times V\subseteq U_V$. The sets $(C_k\times V)\cap U_V$ with $V\in\mathcal V_k$ cover $C\times Y$, and they refine $\mathcal U$. A point $(c_j,y)$ is in such a set only if $k\le j$ and $y\in V$, so it is in finitely many of them. The same argument, for countable covers $\mathcal U$, applies to countably metacompact spaces $Y$. $\blacksquare$
