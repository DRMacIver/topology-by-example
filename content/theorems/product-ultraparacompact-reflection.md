---
name: Ultraparacompactness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.ultraparacompact, arg1.ultraparacompact]
  - [~result.ultraparacompact, arg2.ultraparacompact]
status: lean
lean: TopologyByExample.RefinementRetracts.ultra
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.ultra h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.ultra h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [ultraparacompact](../properties/ultraparacompact.md),
both factors are ultraparacompact.

## Proof

More generally, suppose $B$ is a retract of a ultraparacompact space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

Two traces through the same point come from two members through its image. Disjointness forces those members to agree.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
