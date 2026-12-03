---
name: The corresponding closure–complement subset is a finite interval sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md), the interior
$$\operatorname{int}(A) = (2, 3) \cup (3, 4) \cup (5, 6)$$
is homeomorphic to $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$.

## Proof

The three open intervals $(2, 3)$, $(3, 4)$, and $(5, 6)$ are pairwise disjoint and open in $\mathbb{R}$, hence open in their union $\operatorname{int}(A)$. Therefore $\operatorname{int}(A)$ is their topological disjoint sum, even though the first two intervals share the omitted endpoint $3$. Each nonempty bounded open interval $(a, b) \subseteq \mathbb{R}$ is homeomorphic to $\mathbb{R}$ (for instance via $x \mapsto \tan\bigl(\pi(\frac{x - a}{b - a} - \frac{1}{2})\bigr)$). Taking the disjoint sum of these three homeomorphisms identifies $\operatorname{int}(A)$ with $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$. $\blacksquare$
