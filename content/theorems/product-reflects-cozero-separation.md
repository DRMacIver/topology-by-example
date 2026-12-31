---
name: Factors of a product inherit zero-set separation and basic disconnectedness
kind: transfer
operator: product
clauses:
  - [~result.basically-disconnected, arg1.basically-disconnected]
  - [~result.zero-set-f-space, arg1.zero-set-f-space]
  - [~result.strongly-zero-dimensional, arg1.strongly-zero-dimensional]
  - [~result.cozero-complemented, ~arg2.strongly-connected, arg1.cozero-complemented]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.CozeroFibres.basic_fst
lean_proof: >-
  ⟨TopologyByExample.CozeroFibres.basic_fst,
  TopologyByExample.CozeroFibres.zeroSetF_fst,
  TopologyByExample.CozeroFibres.stronglyZero_fst,
  TopologyByExample.CozeroFibres.complemented_fst⟩
---
## Statement

When $Y$ is nonempty, each of the following properties passes
from the [product](../operators/product.md) $X\times Y$ to $X$.

* [Basic disconnectedness](../properties/basically-disconnected.md)
* [The zero-set F-space property](../properties/zero-set-f-space.md)
* [Strong zero-dimensionality](../properties/strongly-zero-dimensional.md)

If $Y$ is also [strongly connected](../properties/strongly-connected.md),
then [cozero complementation](../properties/cozero-complemented.md)
passes to $X$. All assertions hold with the factors interchanged.

## Proof

The projection is a continuous open surjection. Pulling back
along it preserves cozero sets and commutes with closure.
Openness of the preimage of the closure gives openness of the
closure in $X$.

For the two separation properties pull back the sets by the
projection, find the separators and take their preimages by the
section $x\mapsto(x,y)$ for any fixed $y\in Y$.

If $Y$ is strongly connected a cozero complement in the product
[descends along the projection](open-strongly-connected-fibres-cozero-closures.md)
and density of its union with the given set passes to the image. $\blacksquare$
