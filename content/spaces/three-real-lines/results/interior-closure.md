---
name: The interior of the closure gives the same three-real-line sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\operatorname{int}(\overline A)=(2,4)\cup(5,6)\cup(7,8)$$
is homeomorphic to the sum of three real lines.

## Proof

The three intervals are disjoint open and closed pieces of their union.
Each is homeomorphic to the real line, so their topological sum has the
claimed form. $\blacksquare$
