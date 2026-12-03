---
name: Identification of the complementary real subset
status: lean
lean: TopologyByExample.ClosedRealRaySums.complementInteriorClosureHomeomorph
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb{R} \setminus \operatorname{int}(\overline{A}) = (-\infty, 2] \cup [4, 5] \cup [6, 7] \cup [8, \infty)$$
is homeomorphic to $([0, \infty) \sqcup I \sqcup [0, \infty)) \sqcup I$.

## Proof

Since $\operatorname{int}(\overline{A}) = (2, 4) \cup (5, 6) \cup (7, 8)$, its complement in $\mathbb{R}$ is $(-\infty, 2] \cup [4, 5] \cup [6, 7] \cup [8, \infty)$. The open intervals $(-\infty, 3)$, $(3, \tfrac{11}{2})$, $(\tfrac{11}{2}, \tfrac{15}{2})$, and $(\tfrac{15}{2}, \infty)$ in $\mathbb{R}$ intersect this complement in $(-\infty, 2]$, $[4, 5]$, $[6, 7]$, and $[8, \infty)$ respectively, so these four sets are pairwise disjoint open subsets of their union. Their union is therefore their topological disjoint sum.

The reflection $x \mapsto 2 - x$ and translation $x \mapsto x - 8$ map $(-\infty, 2]$ and $[8, \infty)$ homeomorphically onto $[0, \infty)$, while the translations $x \mapsto x - 4$ and $x \mapsto x - 6$ map $[4, 5]$ and $[6, 7]$ homeomorphically onto $I = [0, 1]$. Taking the disjoint sum of these four homeomorphisms (and reordering the last two summands) identifies $\mathbb{R} \setminus \operatorname{int}(\overline{A})$ with $([0, \infty) \sqcup I \sqcup [0, \infty)) \sqcup I$. $\blacksquare$
