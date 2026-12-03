---
name: The corresponding closure–complement subset is a finite interval sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A \subseteq \mathbb{R}$ generating [fourteen distinct closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md), the set $\overline{\operatorname{int}(\overline{A})}$ equals $[2, 4] \cup [5, 6] \cup [7, 8]$ and is homeomorphic to $(I \sqcup I) \sqcup I$.

## Proof

By the calculation of the [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md), $\overline{\operatorname{int}(\overline{A})} = [2, 4] \cup [5, 6] \cup [7, 8]$. Because the three closed intervals are separated by the open gaps $(4, 5)$ and $(6, 7)$, each is clopen in their union, so the subspace $[2, 4] \cup [5, 6] \cup [7, 8]$ is homeomorphic to the disjoint sum $([2, 4] \sqcup [5, 6]) \sqcup [7, 8]$. The affine homeomorphisms $x \mapsto (x - a) / (b - a)$ from each closed interval $[a, b]$ onto $I = [0, 1]$ combine to give a homeomorphism onto $(I \sqcup I) \sqcup I$. $\blacksquare$
