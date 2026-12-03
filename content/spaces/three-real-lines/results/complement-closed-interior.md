---
name: Complementing the closed interior also gives three real lines
status: lean
lean: TopologyByExample.RealRaySums.complementClosureInteriorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb{R} \setminus \overline{\operatorname{int}(A)}
= (-\infty, 2) \cup (4, 5) \cup (6, \infty)$$
is homeomorphic to $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$.

## Proof

The closure of the interior of $A$ is $[2, 4] \cup [5, 6]$, so its complement in $\mathbb{R}$ is $(-\infty, 2) \cup (4, 5) \cup (6, \infty)$. These three sets are pairwise disjoint and open in $\mathbb{R}$, hence open in their union, so their union is their topological disjoint sum. The bounded open interval $(4, 5)$ is homeomorphic to $\mathbb{R}$, and the open rays $(-\infty, 2)$ and $(6, \infty)$ are homeomorphic to $\mathbb{R}$ via $x \mapsto \ln(2 - x)$ and $x \mapsto \ln(x - 6)$. Taking the disjoint sum of these three homeomorphisms identifies $\mathbb{R} \setminus \overline{\operatorname{int}(A)}$ with $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$. $\blacksquare$
