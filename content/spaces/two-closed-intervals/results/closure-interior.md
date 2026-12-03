---
name: The corresponding closure–complement subset is a finite interval sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.closureInteriorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\overline{\operatorname{int}(A)} = [2, 4] \cup [5, 6]$$
is homeomorphic to $I \sqcup I$.

## Proof

The open sets $(-\infty, \tfrac{9}{2})$ and $(\tfrac{9}{2}, \infty)$ in $\mathbb{R}$ intersect $[2, 4] \cup [5, 6]$ in $[2, 4]$ and $[5, 6]$ respectively, so $[2, 4]$ and $[5, 6]$ are disjoint open subsets of $\overline{\operatorname{int}(A)}$. Their union is therefore their topological disjoint sum. The affine maps $x \mapsto \frac{x - 2}{2}$ and $x \mapsto x - 5$ are homeomorphisms from $[2, 4]$ and $[5, 6]$ onto $I = [0, 1]$. Taking their disjoint sum yields a homeomorphism from $\overline{\operatorname{int}(A)}$ onto $I \sqcup I$. $\blacksquare$
