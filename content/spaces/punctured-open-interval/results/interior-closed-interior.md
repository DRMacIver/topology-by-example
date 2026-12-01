---
name: The interior of the closed interior gives two real lines
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorClosureInteriorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\operatorname{int}(\overline{\operatorname{int}(A)})=(2,4)\cup(5,6)$$
is homeomorphic to the sum of two real lines.

## Proof

The two intervals are disjoint open and closed components of their union.
Each is homeomorphic to $\mathbb R$, giving their union the required sum
topology. $\blacksquare$
