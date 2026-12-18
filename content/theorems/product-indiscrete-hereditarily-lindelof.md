---
name: Products of hereditarily Lindelöf spaces with indiscrete spaces are hereditarily Lindelöf
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
  - [~arg1.indiscrete, ~arg2.hereditarily-lindelof, result.hereditarily-lindelof]
status: lean
lean: TopologyByExample.CocountableOrdinals.hereditary_product
lean_proof: "⟨fun _ _ ↦ TopologyByExample.CocountableOrdinals.hereditary_product, fun _ _ ↦ TopologyByExample.CocountableOrdinals.hereditary_product_left⟩"
---
## Statement

The [product](../operators/product.md) of a
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
and an [indiscrete](../properties/indiscrete.md) space, in either order,
is hereditarily Lindelöf.

## Proof

Let $X$ be hereditarily Lindelöf and $Y$ indiscrete. Given
$S\subseteq X\times Y$, write $p:S\to X$ for the projection.
Each relatively open subset of $S$ is the inverse image of an open
subset of $X$ under $p$. Thus any open cover of $S$ comes from
one of $p(S)$. A countable subcover of $p(S)$ pulls back to a
countable subcover of $S$. Exchanging the coordinates gives the
other case. $\blacksquare$
