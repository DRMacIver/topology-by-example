---
name: Extremal disconnectedness with a hyperconnected factor
kind: transfer
operator: product
clauses:
  - [~arg1.extremally-disconnected, ~arg2.hyperconnected, result.extremally-disconnected]
lean_proof: fun _ _ ↦ TopologyByExample.ProductSeparation.extremallyDisconnected
exchange: true
status: lean
lean: TopologyByExample.ProductSeparation.extremallyDisconnected
---
## Statement

If $X$ is [extremally disconnected](../properties/extremally-disconnected.md)
and $Y$ is [hyperconnected](../properties/hyperconnected.md), then
$X\times Y$ is extremally disconnected.

The same holds with the two factors exchanged.

## Proof

Write $\pi$ for projection onto $X$. For any open set $U$ in the
product, every nonempty vertical section of $U$ is open and hence
dense in $Y$. Thus $\overline U$ contains $\pi^{-1}(\pi[U])$.
As $\pi$ is open and continuous, this gives
$\overline U=\pi^{-1}(\overline{\pi[U]})$. The closure on the right
is open in $X$, so its inverse image is open in the product.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
