---
name: Paracompactness under the continuum hypothesis
status: lean
lean: TopologyByExample.BoxRealPower.paracompact_of_ch
axioms: [ch]
references:
  - {source: steen-seebach-2e, locator: "Appendix, note 109, pp. 224–225"}
---
## Statement

Assuming the [continuum hypothesis](../../../axioms/ch.md), the countable box product of the reals is paracompact.

## Proof

Write $X$ for the box product and identify two sequences when they differ in only finitely many coordinates. Let $q:X\to Q$ be the quotient map. For coordinate sets $U_n$, write
$$E(U)=\{x:\exists N\ \forall n\ge N,\ x(n)\in U_n\}.$$
When the $U_n$ are open, $E(U)$ is open. When they are closed, $E(U)$ is closed: at a point outside $E(U)$, restrict every coordinate missing $U_n$ to its open complement. All these failures persist throughout the resulting box.

The space $Q$ has a clopen neighbourhood basis, and countable intersections of open subsets of $Q$ are open. To see the intersection assertion, choose a box around a representative inside each of the given inverse images. At coordinate $n$, impose the restrictions from the first $n+1$ boxes. A finite prefix change places any point of this diagonal box inside each original box. Membership in a quotient inverse image is unchanged by such a change. For regularity, choose closed interval boxes inside a quotient inverse image and pass to their eventual boxes. Nested closed neighbourhoods now give a clopen neighbourhood inside any prescribed neighbourhood: their intersection equals the intersection of their interiors and is therefore open as well as closed.

The cardinality of $Q$ is at most the continuum. Under CH, choose a clopen refinement of any open cover indexed by $\omega_1$. Subtract all earlier members from each member. Each initial segment is countable, so these differences are clopen. They are pairwise disjoint and still cover, since every point has a least original cover member containing it.

The map $q$ is closed and its fibres are Lindelöf. Each fibre is the countable union of the images of finite-dimensional real spaces obtained by replacing a finite prefix. For closedness, let $G$ be open and contain one fibre. For each $N$, the replacements of the first $N$ coordinates within distance $N+1$ of the representative form a compact set. The tube lemma gives a box of tail variations keeping all these replacements in $G$. Intersect the first $n+1$ tail restrictions at coordinate $n$, also keeping that coordinate within distance one of the representative. The resulting eventual box lies in $G$: a sufficiently large prefix length accommodates every exceptional coordinate. Its image is an open neighbourhood of the quotient point, with inverse image contained in $G$.

Finally, shrink a given open cover of $X$ pointwise, so that the closure of each chosen neighbourhood lies in an original cover member. Cover each fibre by countably many of these neighbourhoods. Closedness of $q$ gives an open neighbourhood of its quotient point whose inverse image lies in their union. Refine this cover of $Q$ by disjoint clopen sets. On each inverse image, the [countable shrinking construction](../../../theorems/clopen-countable-shrinking-refinement.md) supplies a locally finite open refinement. These families combine to a locally finite refinement of the original cover, since their supporting clopen pieces are disjoint and cover $X$.
