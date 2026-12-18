---
name: Para-Lindelöfness passes from nonempty products to both factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.para-lindelof, arg1.para-lindelof]
  - [~result.para-lindelof, arg2.para-lindelof]
status: lean
lean: TopologyByExample.RefinementRetracts.para
lean_proof: "⟨fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.para h).1, fun h ↦ (TopologyByExample.RefinementRetracts.Stable.factors TopologyByExample.RefinementRetracts.para h).2⟩"
---
## Statement

If a [product](../operators/product.md) $X\times Y$ is nonempty and [para-Lindelöf](../properties/para-lindelof.md),
both factors are para-Lindelöf.

## Proof

More generally, suppose $B$ is a retract of a para-Lindelöf space $A$,
with continuous maps $i:B\to A$ and $r:A\to B$ satisfying $r\circ i=1_B$.
Pull an open cover of $B$ back along $r$, refine it in $A$, then take
the inverse image of each member along $i$. The resulting traces refine
the original cover because $i^{-1}(r^{-1}(U))=U$.

Choose a neighbourhood of $i(b)$ meeting only countably many members. Its preimage is a neighbourhood of $b$ meeting at most that many traces.

Each projection of a nonempty product has a continuous section obtained
by fixing a point of the other factor. $\blacksquare$
