---
name: Subparacompactness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.subparacompact, arg1.subparacompact]
  - [~result.subparacompact, arg2.subparacompact]
status: lean
lean: TopologyByExample.RefinementRetracts.subpara
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.subpara h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.subpara h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [subparacompact](../properties/subparacompact.md),
both factors are subparacompact.

## Proof

More generally, suppose $B$ is a retract of a subparacompact space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

For each $b$, take a stage with exactly one member through $i(b)$. At that stage exactly one trace contains $b$.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
