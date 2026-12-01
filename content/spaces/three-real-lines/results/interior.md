---
name: The corresponding closure–complement subset is a finite interval sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
the set $iA$ is $(2,3)\cup(3,4)\cup(5,6)$ and is homeomorphic to $\mathbb R\sqcup\mathbb R\sqcup\mathbb R$.
Here $c$ denotes closure and $i$ interior, applied from right to left.

## Proof

The three intervals are pairwise disjoint and open in their union.
They therefore form a topological sum, even though the first two share
an omitted endpoint. Each interval is homeomorphic to the real line.
Taking the sum of these homeomorphisms gives the claimed identification. $\blacksquare$
