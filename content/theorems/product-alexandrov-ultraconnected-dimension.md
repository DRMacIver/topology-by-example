---
name: Covering dimension with an ultraconnected factor
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg2.ultraconnected, ~arg1.dim-at-most-one, result.dim-at-most-one]
conditions: [arg2.nonempty]
lean_proof: fun _ _ _ ↦ TopologyByExample.UltraconnectedProduct.dimension_one
exchange: true
status: lean
lean: TopologyByExample.UltraconnectedProduct.dimension_one
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) of
[dimension at most one](../properties/dim-at-most-one.md).
For every nonempty [ultraconnected](../properties/ultraconnected.md)
space $Y$, the [product](../operators/product.md) $X\times Y$
has dimension at most one.

The same holds with the two factors exchanged.

## Proof

Given a finite open cover $(U_i)$ of $X\times Y$, put
$V_i=\{x:\{x\}\times Y\subseteq U_i\}$. Each $V_i$ is open
because it is an intersection of open horizontal sections in $X$.
The sets $V_i$ cover $X$. Indeed, on a vertical line one of the $U_i$
must cover the whole line, since a finite family of nonempty closed
sets in $Y$ has nonempty intersection.

Shrink the $V_i$ to an open cover of multiplicity at most two.
Pulling the shrinking back along the first projection gives the
required shrinking of the $U_i$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
