---
name: Covering properties of countable blade fans
kind: transfer
operator: countable-blade-fan
clauses:
  - [~result.lindelof]
  - [~arg1.t1, ~result.countably-metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.not_countablyMetacompactSpace
lean_proof: "⟨TopologyByExample.BladeFan.not_lindelof (X := X) (k := some false), fun h ↦ by let := h; exact TopologyByExample.BladeFan.not_countablyMetacompactSpace (X := X)⟩"
---
## Statement

Let $X$ be a nonempty space. The [countable blade fan](../operators/countable-blade-fan.md) $\Phi_{1}(X)$ is not [Lindelöf](../properties/lindelof.md). If $X$ is a [T₁](../properties/t1.md) space, then $\Phi_{1}(X)$ is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

The set of all points $(y,t)$ of one blade with $t\ge\tfrac12$ is uncountable, closed and discrete. So $\Phi_{1}(X)$ is not Lindelöf.

The points of height $1$ form a closed subspace of $K$ that is a copy of $X\times C$. A set of such points is in $\mathcal J$ if and only if it is countable. So these points form a closed subspace of $\Phi_{1}(X)$ that is homeomorphic to the [Cantor sheet](../operators/cantor-sheet.md) over $X$. This space is [not countably metacompact](cantor-sheet-coverings.md) if $X$ is T₁, and countable metacompactness passes to closed subspaces. $\blacksquare$
