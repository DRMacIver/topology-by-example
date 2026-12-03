---
name: Complementing the closed interior of the closure gives four real lines
status: lean
lean: TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb{R} \setminus \overline{\operatorname{int}(\overline{A})}
= (-\infty, 2) \cup (4, 5) \cup (6, 7) \cup (8, \infty)$$
is homeomorphic to the sum of four real lines.

## Proof

As calculated for $A$ in the [fourteen-set theorem](../../../theorems/fourteen-closure-complement-sets.md), we have $\overline{\operatorname{int}(\overline{A})} = [2, 4] \cup [5, 6] \cup [7, 8]$. Its complement $U = (-\infty, 2) \cup (4, 5) \cup (6, 7) \cup (8, \infty)$ is the union of four pairwise disjoint open subsets of $\mathbb{R}$, so each of the four intervals is open in $U$, and $U$ is their disjoint topological sum (equivalently, separated by cuts at $3$, $11/2$, and $15/2$).

Each bounded open interval $(a, b)$ is homeomorphic to $\mathbb{R}$ (for instance via $x \mapsto \log\frac{x - a}{b - x}$). Each open ray is also homeomorphic to $\mathbb{R}$: map $(8, \infty)$ to $(0, \infty)$ by $x \mapsto x - 8$ and $(-\infty, 2)$ to $(0, \infty)$ by $x \mapsto 2 - x$, then apply $\log : (0, \infty) \to \mathbb{R}$. Combining these four homeomorphisms yields a homeomorphism from $U$ onto $(\mathbb{R} \sqcup \mathbb{R}) \sqcup (\mathbb{R} \sqcup \mathbb{R})$. $\blacksquare$
