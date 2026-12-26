---
name: Products with rationally acyclic compact CW complexes
status: lean
lean: TopologyByExample.BlowUp.CP.product_iff
order: 6
---
## Statement

Let $Y$ be a rationally acyclic compact CW complex. The product
$\mathbb{CP}^n\times Y$ has the fixed-point property if and only if
$n$ is even. The same criterion holds for the homeomorphism
fixed-point property.

## Proof

In even dimension every self-map of $\mathbb{CP}^n$ has
[positive Lefschetz number](../values/fixed.md), so the
[product has the fixed-point property](../../../theorems/lefschetz-numbers-acyclic-product.md).
In odd dimension take the product of the
[fixed-point-free involution](involution.md) with the identity
of $Y$. $\blacksquare$
