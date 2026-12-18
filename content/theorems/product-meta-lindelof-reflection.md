---
name: Meta-Lindelöfness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.meta-lindelof, arg1.meta-lindelof]
  - [~result.meta-lindelof, arg2.meta-lindelof]
status: lean
lean: TopologyByExample.RefinementRetracts.metaL
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.metaL h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.metaL h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [meta-Lindelöf](../properties/meta-lindelof.md),
both factors are meta-Lindelöf.

## Proof

More generally, suppose $B$ is a retract of a meta-Lindelöf space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

The members through a point $b$ are traces of members through $i(b)$, a countable family.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
