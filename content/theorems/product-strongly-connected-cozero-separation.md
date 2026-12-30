---
name: Products with a strongly connected factor preserve separation of zero and cozero sets
kind: transfer
operator: product
clauses:
  - [~arg1.basically-disconnected, ~arg2.strongly-connected, result.basically-disconnected]
  - [~arg1.f-space, ~arg2.strongly-connected, result.f-space]
  - [~arg1.zero-set-f-space, ~arg2.strongly-connected, result.zero-set-f-space]
  - [~arg1.strongly-zero-dimensional, ~arg2.strongly-connected, result.strongly-zero-dimensional]
exchange: true
status: lean
lean: TopologyByExample.CozeroFibres.basic_prod_fst
lean_proof: >-
  ⟨TopologyByExample.CozeroFibres.basic_prod_fst,
  TopologyByExample.CozeroFibres.fSpace_prod_fst,
  TopologyByExample.CozeroFibres.zeroSetF_prod_fst,
  TopologyByExample.CozeroFibres.stronglyZero_prod_fst⟩
---
## Statement

Let $Y$ be [strongly connected](../properties/strongly-connected.md).
Each of the following properties passes from $X$ to the
[product](../operators/product.md) $X\times Y$, in either order.

* [Basic disconnectedness](../properties/basically-disconnected.md)
* [The F-space property](../properties/f-space.md)
* [The zero-set F-space property](../properties/zero-set-f-space.md)
* [Strong zero-dimensionality](../properties/strongly-zero-dimensional.md)

## Proof

For nonempty $Y$, every continuous real function on the product
is constant on each fibre of the first projection by strong
connectedness. The projection is open and surjective. Thus
[zero sets and clopen sets](strongly-connected-fibres-zero-separation.md)
and [cozero closures](open-strongly-connected-fibres-cozero-closures.md)
correspond exactly by preimage. The four properties are immediate
when the product is empty. $\blacksquare$
