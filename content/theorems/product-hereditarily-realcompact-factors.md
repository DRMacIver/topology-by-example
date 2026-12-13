---
name: Factors of a nonempty hereditarily realcompact product are hereditarily realcompact
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.hereditarily-realcompact, arg1.hereditarily-realcompact]
  - [~result.hereditarily-realcompact, arg2.hereditarily-realcompact]
status: lean
lean: TopologyByExample.hereditaryRealcompact_factors
lean_proof: "⟨fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).1, fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).2⟩"
---
## Statement

If $X\times Y$ is nonempty and hereditarily realcompact, both $X$ and $Y$
are hereditarily realcompact.

## Proof

Fixing a point in one factor embeds the other in the product.
Every subspace of either factor thus embeds in the product and is realcompact. $\blacksquare$
