---
name: The interior of the closure gives the same three-real-line sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\operatorname{int}(\overline{A}) = (2, 4) \cup (5, 6) \cup (7, 8)$$
is homeomorphic to $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$.

## Proof

The three open intervals $(2, 4)$, $(5, 6)$, and $(7, 8)$ are pairwise disjoint and open in $\mathbb{R}$, hence open in their union $\operatorname{int}(\overline{A})$, which is therefore their topological disjoint sum. Each nonempty bounded open interval is homeomorphic to $\mathbb{R}$, so the disjoint sum of these three homeomorphisms identifies $\operatorname{int}(\overline{A})$ with $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$. $\blacksquare$
