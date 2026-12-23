---
name: Covering properties of layered blade fans
kind: transfer
operator: layered-blade-fan
clauses:
  - [result.countably-metacompact]
  - [~result.lindelof]
  - [~arg1.t1, ~result.metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.not_metacompactSpace_layered
lean_proof: "⟨TopologyByExample.BladeFan.countablyMetacompactSpace_layered (X := X), TopologyByExample.BladeFan.not_lindelof (X := X) (k := some true), fun h ↦ by let := h; exact TopologyByExample.BladeFan.not_metacompactSpace_layered (X := X)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ is [countably metacompact](../properties/countably-metacompact.md) but not [Lindelöf](../properties/lindelof.md). If $X$ is a [T₁](../properties/t1.md) space, then $\Phi_{1}^{\ast}(X)$ is not [metacompact](../properties/metacompact.md).

## Proof

Let $L_n$ be the union of $\{\infty\}$ and all blades of level less than $n$. These sets are in $\mathcal J$, and their union is the whole space. If $F$ is closed in $\Phi_{1}^{\ast}(X)$, then the sets $L_n\setminus F$ are in $\mathcal J$, so they are closed, and $F$ is the intersection of their complements. So $\Phi_{1}^{\ast}(X)$ is a $G_\delta$ space, and hence it is [countably metacompact](gdelta-space-implies-countably-metacompact.md). The set of all points $(y,t)$ of one blade with $t\ge\tfrac12$ is uncountable, closed and discrete. So $\Phi_{1}^{\ast}(X)$ is not Lindelöf.

The points of height $1$ form a closed subspace of $K$ that is a copy of $X\times C$. A set of such points is in $\mathcal J$ if and only if, for some $n$, only countably many of its points $(x,c,1)$ have $\ell(c)\ge n$. So these points form a closed subspace of $\Phi_{1}^{\ast}(X)$ that is homeomorphic to the [layered Cantor sheet](../operators/layered-cantor-sheet.md) over $X$. This space is [not metacompact](layered-cantor-sheet-coverings.md) if $X$ is T₁, and metacompactness passes to closed subspaces. $\blacksquare$
