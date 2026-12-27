---
name: 'Multiplication by Baire space'
order: 6
status: lean
lean: TopologyByExample.MichaelScale.Family.product_not_lindelof
---
## Statement

If $A$ is uncountable, $\mathbb N^{\mathbb N}\times M(A)$ is not
Lindelöf.

## Proof

Use the identity of Baire space in the [closed relation](obstruction.md).
The projection covers every $a\in A$ by taking its own enumeration. $\blacksquare$
