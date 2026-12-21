---
name: Products of well-based spaces with Alexandrov spaces are well-based
kind: transfer
operator: product
clauses:
  - [~arg1.well-based, ~arg2.alexandrov, result.well-based]
  - [~arg1.alexandrov, ~arg2.well-based, result.well-based]
status: lean
lean: TopologyByExample.RadialMore.prod_alexandrov
lean_proof: "⟨fun _ _ ↦ TopologyByExample.RadialMore.prod_alexandrov, fun _ _ ↦ TopologyByExample.RadialMore.alexandrov_prod⟩"
---
## Statement

The [product](../operators/product.md) of a [well-based](../properties/well-based.md)
space and an [Alexandrov space](../properties/alexandrov.md) is well-based
in either order.

## Proof

Let $(U_i)_{i\in I}$ be a decreasing neighbourhood base at $x$ indexed
by a well-order. At $y$ in the Alexandrov factor the intersection $V$
of all open neighbourhoods is open. Every neighbourhood of $(x,y)$
contains a product of neighbourhoods of $x$ and $y$, so it contains
$U_i\times V$ for some $i$. These rectangles form a decreasing base
with the same index set. Exchanging the factors gives the other case.
$\blacksquare$
