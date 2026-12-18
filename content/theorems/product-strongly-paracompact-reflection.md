---
name: Strong paracompactness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.strongly-paracompact, arg1.strongly-paracompact]
  - [~result.strongly-paracompact, arg2.strongly-paracompact]
status: lean
lean: TopologyByExample.RefinementRetracts.strong
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.strong h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.strong h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [strongly paracompact](../properties/strongly-paracompact.md),
both factors are strongly paracompact.

## Proof

More generally, suppose $B$ is a retract of a strongly paracompact space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

If two traces intersect, their original sets intersect. Fix a representative for a given trace. Every trace meeting it comes from one of the finitely many sets meeting that representative.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
