---
name: Submetacompactness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.submetacompact, arg1.submetacompact]
  - [~result.submetacompact, arg2.submetacompact]
status: lean
lean: TopologyByExample.RefinementRetracts.submeta
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.submeta h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.submeta h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [submetacompact](../properties/submetacompact.md),
both factors are submetacompact.

## Proof

More generally, suppose $B$ is a retract of a submetacompact space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

For each $b$, choose a stage with only finitely many members through $i(b)$. Only their traces can contain $b$ at that stage.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
