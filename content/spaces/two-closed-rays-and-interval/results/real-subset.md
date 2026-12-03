---
name: Identification of the complementary real subset
status: lean
lean: TopologyByExample.ClosedRealRaySums.complementInteriorClosureInteriorHomeomorph
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb{R} \setminus \operatorname{int}(\overline{\operatorname{int}(A)}) = (-\infty, 2] \cup [4, 5] \cup [6, \infty)$$
is homeomorphic to $[0, \infty) \sqcup I \sqcup [0, \infty)$.

## Proof

Since $\operatorname{int}(\overline{\operatorname{int}(A)}) = (2, 4) \cup (5, 6)$, its complement in $\mathbb{R}$ is $(-\infty, 2] \cup [4, 5] \cup [6, \infty)$. The open intervals $(-\infty, 3)$, $(3, \tfrac{11}{2})$, and $(\tfrac{11}{2}, \infty)$ in $\mathbb{R}$ intersect this complement in $(-\infty, 2]$, $[4, 5]$, and $[6, \infty)$ respectively, so these three sets are pairwise disjoint open subsets of their union. Their union is therefore their topological disjoint sum.

The reflection $x \mapsto 2 - x$ maps $(-\infty, 2]$ homeomorphically onto $[0, \infty)$, the translation $x \mapsto x - 4$ maps $[4, 5]$ homeomorphically onto $I = [0, 1]$, and the translation $x \mapsto x - 6$ maps $[6, \infty)$ homeomorphically onto $[0, \infty)$. Taking the disjoint sum of these three homeomorphisms identifies $\mathbb{R} \setminus \operatorname{int}(\overline{\operatorname{int}(A)})$ with $[0, \infty) \sqcup I \sqcup [0, \infty)$. $\blacksquare$
